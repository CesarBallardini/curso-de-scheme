---
prev:
  text: "5.5 Componer y construir"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-5
next:
  text: "5.7 Funciones constantes, construcción condicional y datos hechos de funciones"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-7
---

# 5.6 Reducir y acumular

El capítulo 3 escribió tres moldes de recursión sobre listas. «Transformar» da una lista del mismo
largo, y la sección 5.1 lo convirtió en `mapeo`. «Filtrar» da una lista más corta, y la 5.4 lo
convirtió en `filtrar`. Falta el tercero, el molde «acumular» de la sección 3.4: el que **reduce**
una lista a un solo valor, como la suma, el producto, el largo o el máximo.

Esta sección lo convierte en una función que recibe la operación. MacLennan lo llama **reducción**
cuando no lleva valor de partida, y **acumulación** cuando lo lleva. Hay dos maneras de recorrer la
lista: desde el final, con las cuentas pendientes de la sección 3.4, o desde el principio, con el
acumulador de la 3.7. Con las dos, el capítulo 3 se reescribe sin recursión, y la misma idea alcanza
para los árboles y para las consultas sobre registros.

::: actividad Antes de empezar
Escribir con todos sus paréntesis la cuenta que hace `(suma '(4 7 2))` de la sección 3.4, y la que
hace `(suma-de-cola '(4 7 2))` de la 3.7. ¿Qué dos números se suman primero en cada una? ¿Qué número
usa cada una para la lista vacía? Si en lugar de sumar se restara, ¿darían lo mismo?
:::

## Plegar por la derecha

`suma` y `producto`, de la sección 3.4, tienen la misma forma. Difieren en dos lugares: el valor de
la lista vacía (0 o 1) y la operación que junta el primer elemento con el resultado del resto (`+` o
`*`). La receta de abstracción de la sección 5.2 convierte esos dos lugares en parámetros, y sale
`plegar-derecha`.

::: ejemplo 5-6-plegar-derecha plegar-derecha, acumula y la composición de una lista de funciones
<small>Fuentes: L6-ej12, ML-6-ej9, FRSF-clase2411-acumular, UA-T2-5.7, C211-24-Lec18, FRBA-M5,
BB-5.13, PRE-3.1a, DP-ej-factorial-con-plegado, SICP-ej-interfaces-convencionales.</small>
:::

- **Los dos parámetros.** `plegar-derecha` recibe la operación `f`, el valor `inicial` de la lista
  vacía y la lista. Con `+` y 0 es `suma`; con `*` y 1, `producto`. El nombre viene del inglés
  *fold*: la lista se pliega sobre sí misma hasta quedar en un solo valor. La solución del ejercicio
  5-2-02 la había escrito con el nombre `elementos-combinados`.
- **La firma.** `(a b -> b) b (lista-de a) -> b` dice que `f` recibe un elemento de la lista y un
  resultado parcial, y devuelve otro resultado del mismo tipo. El valor inicial también es un
  resultado: es lo que vale la lista vacía.
- **La traza.** La sustitución de la sección 2.6 muestra que las sumas quedan pendientes, una
  dentro de otra, hasta llegar a la vacía:

  | Expresión | Qué pasó |
  |---|---|
  | `(plegar-derecha + 0 '(1 2 3))` | la expresión de partida |
  | `(+ 1 (plegar-derecha + 0 '(2 3)))` | el primer elemento, con el plegado del resto |
  | `(+ 1 (+ 2 (plegar-derecha + 0 '(3))))` | lo mismo con el resto |
  | `(+ 1 (+ 2 (+ 3 (plegar-derecha + 0 '()))))` | el último |
  | `(+ 1 (+ 2 (+ 3 0)))` | la vacía da el valor inicial |
  | `6` | las sumas pendientes, de adentro hacia afuera |

  La cuenta se anida hacia la **derecha**, y la primera suma que se hace es la del último elemento con
  el valor inicial. Por eso se llama plegado por la derecha.
- **Cambiar los `cons`.** Es la lectura de John Hughes en «Why Functional Programming Matters». La
  lista `(1 2 3)` es `(cons 1 (cons 2 (cons 3 '())))`. Plegarla es cambiar cada `cons` por `f` y la
  vacía del final por `inicial`:

  ```dot
  digraph {
    node [fontsize=11]
    subgraph cluster_lista {
      label="(1 2 3)"
      style=dashed
      c1 [label="cons", shape=box]
      c2 [label="cons", shape=box]
      c3 [label="cons", shape=box]
      u1 [label="1", shape=plaintext]
      u2 [label="2", shape=plaintext]
      u3 [label="3", shape=plaintext]
      v [label="'()", shape=plaintext]
      c1 -> u1
      c1 -> c2
      c2 -> u2
      c2 -> c3
      c3 -> u3
      c3 -> v
    }
    subgraph cluster_suma {
      label="(plegar-derecha + 0 '(1 2 3))"
      style=dashed
      s1 [label="+", shape=box]
      s2 [label="+", shape=box]
      s3 [label="+", shape=box]
      w1 [label="1", shape=plaintext]
      w2 [label="2", shape=plaintext]
      w3 [label="3", shape=plaintext]
      z [label="0", shape=plaintext]
      s1 -> w1
      s1 -> s2
      s2 -> w2
      s2 -> s3
      s3 -> w3
      s3 -> z
    }
  }
  ```

  Si `f` es `cons` y el inicial es `'()`, no cambia nada: el plegado rearma la misma lista. Con otra
  lista en lugar de la vacía, la primera queda pegada adelante de la segunda: es `concatenada` de la
  sección 3.3. Con `append` y `'()`, una lista de listas se une en una sola, como
  `aplanada-un-nivel` del ejercicio 3-3-01; con `string-append` y `""`, una lista de cadenas, como
  `pegadas` del ejercicio 3-4-09.
- **Dos tipos distintos.** `f` no tiene por qué recibir dos datos del mismo tipo. Para el largo, `f`
  recibe un elemento, que no mira, y el largo del resto, que es un número: la `lambda` suma 1.
  MacLennan llama **reducción** al plegado sin valor inicial, que solo sirve para listas no vacías
  y para una `f` que junta dos datos del mismo tipo, y **acumulación** al que lleva valor inicial,
  como `plegar-derecha`: con ese valor, `f` puede recibir datos de tipos distintos.
- **`and` y `or` no se pueden pasar.** Son formas especiales, no procedimientos (secciones 1.6
  y 2.5): no tienen un valor que se pueda dar como argumento, y `(plegar-derecha and #t l)` es un
  error. Una `lambda` las envuelve, y con ellas salen `todos?` y `alguno?` de la sección 5.4. Hay una diferencia:
  la de 5.4 se detiene en el primer elemento que no cumple, y la del plegado no, porque el resultado
  del resto se calcula antes de llamar a `f`: es el orden aplicativo de la sección 2.2.
- **El `acumula` de la cátedra.** La cátedra escribe el plegado por la derecha con los argumentos
  de a uno, como en la sección 5.3, y lo llama `acumular`, por el *accumulate* de SICP; aquí se
  llama `acumula`. Recibe la operación y el valor inicial, y devuelve la función que pliega una
  lista. Con él, `suma` y `producto` se definen sin parámetro.
- **Una lista de funciones.** La cátedra pliega también una lista de funciones, con `componer` de
  la sección 5.5 como operación. ¿Qué va en la vacía? El neutro de `componer`, la función que deja su
  argumento como está, `(lambda (x) x)`: componerla con cualquier `f` da `f`, como sumar 0 deja el
  número como está. La cátedra llama `componer-funciones` a esta función; aquí se nombra por lo que
  devuelve, `compuesta`. `((compuesta (list cuadrado car cdr)) '(10 20 30))` aplica primero `cdr`,
  después `car` y por último `cuadrado`: la última de la lista va primero, como en $f \circ g \circ h$.

La solución del ejercicio 5-3-21 recorre una lista con un «visitante» que recibe un elemento y lo ya
hecho: son los dos datos que recibe la `f` de `plegar-derecha`. Para probar una variante: plegar con
`max` y un número muy chico como inicial; escribir con `plegar-derecha` la lista de los dobles;
plegar con `list` en lugar de `+` para ver la forma de la cuenta.

## Acumular por la izquierda

La sección 3.7 escribió la suma de otra manera: `suma-desde` lleva en un parámetro lo que ya se sumó
y le agrega cada elemento, de izquierda a derecha, sin dejar nada pendiente. Esa forma también se
abstrae: la operación y el valor de partida pasan a ser parámetros, y sale `plegar-izquierda`.

::: ejemplo 5-6-plegar-izquierda plegar-izquierda, la dirección y el archivo maestro
<small>Fuentes: ML-6-ej10, PY-sp21-hw08.accumulate-tail, DP-ej-plegar-por-ambos-lados.</small>
:::

- **Lo acumulado va primero.** `f` recibe lo acumulado hasta ahí y el elemento siguiente, en ese
  orden: la firma es `(b a -> b) b (lista-de a) -> b`. Es el orden en que se escriben las cuentas: lo
  que ya se hizo a la izquierda, lo nuevo a la derecha.
- **La traza no crece.** Cada llamada a `plegar-izquierda` es lo último que hace la anterior, en
  posición de cola (sección 3.7): el proceso es iterativo, y cada renglón de la traza es una sola
  llamada con lo acumulado en el segundo argumento. La cuenta que se hizo, en cambio, está anidada
  hacia la **izquierda**: `(+ (+ (+ 0 5) 2) 7)`. La solución del ejercicio 5-1-20 ya había anunciado
  este acumulador con la cuenta como parámetro.
- **La dirección importa.** Con la resta, los dos plegados dan distinto. Por la derecha,
  `(- 10 (- 4 (- 3 0)))` da 9; por la izquierda, `(- (- (- 0 10) 4) 3)` da −17. Para restarle a 10 los
  demás, el 10 va como valor de partida. Con las cifras pasa lo mismo: por la izquierda cada cifra
  nueva corre lo ya leído y `(1 7 5)` da 175; por la derecha, 571.
- **La reversa.** Por la izquierda, cada elemento va adelante de los ya pasados, como en
  `invertida-sobre` de la sección 3.7, y la lista sale al revés. Como `f` recibe primero lo
  acumulado, la `lambda` da vuelta los argumentos de `cons`. Sin darlos vuelta salen los pares mal
  armados del ejemplo 3-7-al-reves.
- **Un archivo maestro.** MacLennan muestra un uso clásico. El personal está en una tabla de la
  sección 3.9, del número de legajo a un registro, y llegan novedades: pares con un número y su
  registro nuevo, en el orden en que llegaron. Cada novedad se aplica sobre la tabla que dejó la
  anterior, con `sobrescrita` de 3.9. Es un plegado por la izquierda, con el maestro viejo como valor
  de partida. El orden importa cuando un legajo tiene dos novedades: por la izquierda queda la
  última que llegó, y por la derecha, la primera.
- **Otros órdenes.** Racket trae un `foldl` que pasa a `f` el elemento primero y lo acumulado después,
  al revés que `plegar-izquierda`. Este curso usa sus propios plegados, escritos en cada bloque.

Para probar una variante: armar un árbol binario de búsqueda con `insertado` de la sección 4.3,
plegando por la izquierda una lista de números sobre el árbol vacío; escribir la reversa con
`plegar-derecha` y `append`, y comparar cuántas veces se recorre la lista.

## Cuándo dan lo mismo

Con la suma de una lista de exactos, las dos direcciones dan lo mismo. Hacen falta dos cosas. La
operación tiene que ser **asociativa**: $(a + b) + c = a + (b + c)$, para que el lugar de los
paréntesis no importe. Y el valor inicial tiene que ser su **neutro**, a los dos lados: $0 + a = a$ y
$a + 0 = a$, para que no importe si va al principio o al final. La suma con 0, el producto con 1,
`append` con `'()` y `componer` con la identidad cumplen las dos; la resta no es asociativa, y por
eso da distinto.

Con números inexactos aparece una sorpresa: la suma de la computadora no es del todo asociativa,
porque cada suma redondea (sección 1.2). El orden de las sumas cambia la última cifra:

| Expresión | Valor |
|---|---|
| `(plegar-derecha + 0 '(0.1 0.2 0.3))` | `0.6` |
| `(plegar-izquierda + 0 '(0.1 0.2 0.3))` | `0.6000000000000001` |
| `(+ 0.1 (+ 0.2 0.3))` | `0.6` |
| `(+ (+ 0.1 0.2) 0.3)` | `0.6000000000000001` |

Hoot y Racket escriben los mismos valores. Ninguno de los dos está mal: son dos cuentas distintas con
el mismo redondeo. Por eso los resultados inexactos se comparan con `probar-aprox`.

Cuando las dos direcciones dan lo mismo, se elige por otras razones. El plegado por la izquierda no
deja cuentas pendientes. El de la derecha arma las listas en su orden, y es el que hace falta para
`mapeo`. Y si la operación es asociativa, el orden importa tan poco que la lista se puede partir por
la mitad, reducir cada mitad por separado y juntar los dos resultados. MacLennan la llama reducción
**independiente del orden**; aquí se la llama **reducción en árbol**, por la forma que toma la
cuenta. Con procesadores suficientes, las dos mitades de cada nivel se reducen a la vez, y el tiempo
crece con el logaritmo del largo; con un solo procesador, los pasos son tantos como en un plegado.
La asociatividad ya había servido en la sección 5.2, en la potencia rápida del ejercicio 5-2-10. La
práctica escribe la reducción por mitades (ejercicio 5-6-34).

Las funciones del capítulo 3 que siguen el molde «acumular» se escriben ahora con un plegado, sin
llamarse a sí mismas. Elegir la dirección es parte del ejercicio.

::: ejercicio 5-6-01 El capítulo 3 con plegados
★ **(2)** `plegar-derecha` y `plegar-izquierda` están escritas en el bloque. Escribir con un solo
plegado cada una, sin que se llamen a sí mismas: **A.** `largo`, la cantidad de elementos de una
lista. **B.** `maximo`, el mayor número de una lista no vacía. **C.** `reversa`, los elementos de una
lista en el orden inverso. **D.** `mapeo`, la lista de los valores de una función en cada elemento,
en el mismo orden. Verificar prueba las cuatro con listas de distintos largos y, en `mapeo`, con
funciones distintas.

<small>Fuentes: UA-P05-E4, C311-a1-20, HtDP2e-ej-273, ML-6.97, COMP210-S03-Lab08,
WFM-ej-duplicar-a-map.</small>
:::

::: predecir 5-6-01 Restas por los dos lados
Predecir el valor de cada plegado, con las definiciones de la sección.

<small>Fuentes: CHI-EJ-2.11.</small>
:::

[Solución del ejercicio 5-6-01](./soluciones-5-6.md#ejercicio-5-6-01)

El máximo de la cátedra no tiene valor inicial: el primer elemento hace de valor de partida y se
compara con los demás. Es una **reducción** en el sentido de MacLennan, para listas no vacías, y un
parcial de la cátedra la pide como una función que devuelve otra.

::: ejercicio 5-6-02 reduccion-izquierda
★ **(2)** La cátedra llama `reduceIz` a esta función; aquí se nombra por lo que devuelve. Escribir
`reduccion-izquierda`, que recibe una función `f` de dos argumentos y devuelve una función que recibe
una lista no vacía. Esa función aplica `f` a los dos primeros elementos; después, al resultado y al
tercero; y así hasta el último. Con un solo elemento, lo devuelve. Escribirla con recursión de cola,
sin usar `plegar-izquierda`: por ejemplo, reemplazando los dos primeros elementos por el resultado de
`f` y reduciendo la lista que queda. `((reduccion-izquierda +) '(1 2 3 4 10))` da 20, y
`((reduccion-izquierda max) '(3 5 1 8 6 7))`, 8. Verificar aplica la función que devuelve
`reduccion-izquierda` con varias `f`, y guarda dos de las funciones devueltas a la vez, para
comprobar que cada una conserva sus datos.

<small>Fuentes: FRSF-parcial-2C2022-ej3, HtDP2e-ej-507, CS3-sp05-mt2-P1, UA-P06-E3a.</small>
:::

[Solución del ejercicio 5-6-02](./soluciones-5-6.md#ejercicio-5-6-02)

## La sumatoria como tubería

La `sumatoria` de la sección 5.2 hace tres cosas en una sola recursión: recorre los valores de `i`,
calcula el término de cada uno y los suma. Con los plegados, cada cosa puede ser una etapa aparte.

::: ejemplo 5-6-sumatoria-con-plegar la sumatoria en tres etapas
<small>Fuentes: L6-ej13.</small>
:::

- **Tres etapas.** `intervalo`, de la sección 3.6, da los valores de `i` como lista; `map` calcula el
  término de cada uno; `plegar-derecha` con `+` y 0 los suma. `suma-de-terminos` junta las tres, y se
  lee de adentro hacia afuera, en el orden en que pasan los datos.
- **Cada etapa se cambia sola.** Con `*` y 1 en lugar de `+` y 0, el plegado da el factorial. Con un
  filtro en el medio, `filtrar` de la sección 5.4, la suma es solo la de los impares. Ninguna etapa
  sabe nada de las otras, y cada una se prueba por separado.
- **Una tubería.** Con `componer` y las secciones, las etapas forman una función que no nombra la
  lista, como las tuberías de la sección 5.5:

  ```dot
  digraph {
    rankdir=LR
    node [shape=box, fontsize=11]
    datos [label="(intervalo 1 9)", shape=plaintext]
    f [label="filtrar odd?"]
    m [label="map cuadrado"]
    s [label="plegar-derecha + 0"]
    r [label="165", shape=plaintext]
    datos -> f -> m -> s -> r
  }
  ```

  SICP llama a esta forma **interfaces convencionales**: enumerar, filtrar, transformar y acumular,
  cada etapa con la lista como dato que pasa de una a otra. Muchos programas distintos resultan ser la
  misma tubería con otras piezas.
- **Lo que cuesta.** La versión en etapas arma listas que la `sumatoria` no arma: la de los valores de
  `i` y la de los términos. Para sumar de 1 a 1000, arma dos listas de mil elementos. Es el precio de
  la separación. El capítulo 6 vuelve a esta tubería con flujos, listas cuyos elementos se calculan
  solo cuando hacen falta.

Para probar una variante: sumar los cubos de 1 a 5 con `suma-de-terminos`; cambiar el plegado de la
tubería por `plegar-izquierda` y ver si cambia el resultado; agregarle una etapa que se quede con
los múltiplos de 3.

## Plegar un árbol

Las funciones de la sección 4.2 sobre árboles binarios tienen todas la misma forma: un valor para el
árbol vacío, y una cuenta que junta la raíz con los resultados de los dos subárboles. La sección 5.2
encontró la forma de las de árboles n-arios: algo con el nodo, `map` sobre los hijos y una manera de
juntar los resultados. Las dos se abstraen como `plegar-derecha`.

::: ejemplo 5-6-plegar-arbol plegar-arbol para árboles binarios y n-arios
<small>Fuentes: L13-ej5, WFM-ej-plegar-reemplaza, DP-6.1-3.</small>
:::

- **El binario.** `plegar-arbol` recibe `f`, el valor `inicial` del árbol vacío y el árbol. `f` recibe
  tres datos: la raíz y los resultados de plegar el subárbol izquierdo y el derecho. Su firma es
  `(a b b -> b) b (arbol-de a) -> b`.
- **Las funciones de la sección 4.2 como casos.** La suma junta los tres con `+`; la cantidad de
  nodos suma 1 a los dos resultados, sin mirar la raíz; la altura suma 1 al mayor, con −1 para el
  vacío, como en 4-2-medir.
- **Cambiar los constructores.** Como con las listas, plegar un árbol es cambiar cada `crea-arbol` por
  `f` y cada vacío por `inicial`: con `crea-arbol` y el vacío, el plegado rearma el mismo árbol.
  Cambiando un poco la `f`, salen otros árboles: el de los cuadrados de los valores, y el espejo de la
  sección 4.2, que pone el resultado derecho a la izquierda. Con `append`, el recorrido en inorden.
  Una sola recursión, escrita una vez, hace todo eso.
- **El n-ario.** Un nodo n-ario no tiene dos subárboles sino una lista de hijos, y no hay árbol vacío.
  `plegar-arbol-nario` pliega cada hijo con `map` y le pasa a `f` el valor del nodo y la **lista** de
  los resultados de los hijos. Una hoja le pasa la lista vacía.
- **Juntar la lista de resultados es otro plegado.** La cantidad de nodos y la suma pliegan la lista
  de resultados con `+`. La altura toma el mayor de los resultados más uno, y como una hoja da la
  lista vacía, el valor inicial 0 es justo la altura de una hoja: no hace falta preguntar. El preorden
  y las hojas juntan listas con `append`; las hojas son el valor del nodo cuando no hay resultados.
  Era lo que anunciaba el ejercicio 4-4-25.

Para probar una variante: el máximo de los valores del árbol binario (¿qué valor inicial sirve?); el
postorden del árbol n-ario; la cantidad de hojas del binario, con una `f` que pregunta si los dos
resultados son 0.

## Consultas sobre registros

La cátedra termina su clase de orden superior con una consulta sobre una lista de registros: el mayor
salario de los programadores. Con `filtrar`, `map` y un plegado, la consulta se escribe como se dice.

::: ejemplo 5-6-registros el mayor sueldo de un área, el total y el promedio
<small>Fuentes: FRSF-clase2411-registros.</small>
:::

- **El registro.** Un legajo tiene nombre, área y sueldo, con la barrera de registros de la sección
  4.1: `crea-legajo` y un selector por campo. La consulta usa solo los selectores.
- **Tres pasos.** Elegir los legajos del área con `filtrar`; sacar el sueldo de cada uno con `map`; y
  quedarse con el mayor. El último paso es el `maximo` de la cátedra: el primer sueldo como valor de
  partida, y `max` con cada uno de los demás.
- **Un área vacía.** Si nadie trabaja en el área, el filtro da la lista vacía, y el máximo no tiene
  primer elemento: el `car` de la vacía es un error. `max` no tiene neutro, y por eso el plegado sin
  valor inicial no sirve para la vacía, como `(apply max '())` en la sección 5.2. El total, en
  cambio, es una suma, y la suma de la vacía es 0.
- **El legajo entero.** Para saber **quién** cobra más, el plegado compara legajos en lugar de
  números, y se queda con uno: lo acumulado puede ser un registro.
- **Varias cuentas en un recorrido.** Para el promedio hacen falta la cantidad y el total. Un plegado
  puede acumular un par `(cantidad . total)` y calcular los dos en una sola pasada; el promedio es el
  cociente.

Estas consultas son las de una base de datos: elegir filas, elegir columnas y resumir. El proyecto
del capítulo 8 las arma completas. Para probar una variante: la cantidad de legajos de cada área; el
nombre del que menos cobra en toda la empresa; el total de sueldos sin el área de gerencia.

::: haskell
Haskell trae los dos plegados para listas. Sus firmas muestran que la función cambia el orden de sus
argumentos, como en `plegar-derecha` y `plegar-izquierda`:

```haskell
foldr :: (a -> b -> b) -> b -> [a] -> b
foldl :: (b -> a -> b) -> b -> [a] -> b

foldr (-) 0 [10, 4, 3]      -- 9:   10 - (4 - (3 - 0))
foldl (-) 0 [10, 4, 3]      -- -17: ((0 - 10) - 4) - 3
foldl (flip (:)) [] "sol"   -- "los": la reversa
foldl1 max [3, 5, 1, 8]     -- 8: sin valor inicial, el reduceIz de la cátedra
scanl (+) 0 [1, 2, 3, 4]    -- [0,1,3,6,10]: las sumas parciales
```

`scanl` devuelve todos los valores que va tomando lo acumulado, no solo el último: las
**acumulaciones parciales**, que la práctica escribe en Scheme (ejercicio 5-6-20). La `listaAAbb`
de la sección 4.3 arma un árbol de búsqueda con `foldl`.

Haskell evalúa de manera perezosa (capítulo 6): `foldr (&&) True` se detiene en el primer `False`,
porque `(&&)` no mira su segundo argumento si el primero es falso. El `todos?` hecho con
`plegar-derecha` no se detiene.

En Standard ML, `foldl` y `foldr` tienen la misma firma: la función recibe siempre el elemento
primero y lo acumulado después, como un par. Con la resta, los dos dan 9:

```ocaml
foldl : ('a * 'b -> 'b) -> 'b -> 'a list -> 'b
foldr : ('a * 'b -> 'b) -> 'b -> 'a list -> 'b

foldl (op -) 0 [10, 4, 3];   (* 9: 3 - (4 - (10 - 0)) *)
foldr (op -) 0 [10, 4, 3];   (* 9: 10 - (4 - (3 - 0)) *)
```

OCaml sigue a Haskell en el orden de los argumentos de la función, pero `List.fold_right` recibe la
lista antes que el valor inicial: `List.fold_right (+) [1; 2; 3] 0`.
:::

## Lo que viene

La práctica empieza escribiendo los plegados a mano, y sigue con tablas para predecir, clasificar y
completar plegados: cuándo coinciden las dos direcciones, qué abstracción conviene a cada tarea,
dónde está el error. Hay consultas con un plegado (lluvias, promedios, figuras, un diccionario y una
discoteca), funciones generales escritas con plegados (`mapeo`, `filtrar` y la evaluación de un
polinomio, las acumulaciones parciales, los prefijos), matrices, plegados de listas anidadas y de
árboles de piezas, la reducción por mitades, un MapReduce de juguete con un índice invertido, y el
torneo del dilema del prisionero.

La identidad, `(lambda (x) x)`, apareció como neutro de `componer`. La sección 5.7 le da nombre,
junto a las funciones constantes y a la construcción condicional, y usa funciones como datos: un
conjunto que es su propia pregunta de pertenencia.

Ejercicios de esta sección: [Práctica 5.6](./practica-5-6.md).
