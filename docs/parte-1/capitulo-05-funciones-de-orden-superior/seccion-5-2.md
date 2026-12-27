---
prev:
  text: "5.1 Funciones como valores"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-1
next:
  text: "5.3 Secciones y currificación"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-3
---

# 5.2 Abstracción funcional

La sección 5.1 tomó tres funciones de la sección 3.5 que solo diferían en la cuenta que le hacían
a cada elemento, y las convirtió en una: `mapeo`. Esta sección repite la operación con funciones
que se parecen menos. Dos sumas que avanzan de distinta manera, una potencia y una pila de dibujos,
dos inserciones que arman el resultado al revés, un árbol cuyos hijos se recorren con una función
propia. En cada caso se ponen dos funciones una al lado de la otra, se marca en qué difieren, y lo
que difiere pasa a ser un parámetro. Casi siempre ese parámetro es una función.

Para pasar esas funciones hace falta una manera cómoda de escribirlas en el lugar, sin buscarles
un nombre. Por ahí empieza la sección.

::: actividad Antes de empezar
Escribir en un papel, una debajo de la otra, `suma-de-cuadrados` y `suma-de-cubos` del ejercicio
1-8-10. Subrayar todo lo que es distinto entre las dos. ¿Cuántas cosas son? ¿Alguna de ellas es un
número, o son todas cuentas? Si hubiera que escribir una sola función que diera las dos, ¿qué
parámetros nuevos tendría?
:::

## Funciones sin nombre

En matemática, la función que duplica se puede nombrar, $d(x) = 2x$, o escribir sin nombre:
$x \mapsto 2x$, «la función que a cada $x$ le hace corresponder $2x$». MacLennan llama
**abstracción funcional** a esa notación, porque abstrae la $x$ de la expresión $2x$, y la usa para
pasar funciones como argumento sin definirlas antes. La palabra vuelve en el capítulo 6: en el
cálculo lambda, $\lambda x.M$ es una abstracción. En Scheme, $x \mapsto 2x$ es
`(lambda (x) (* 2 x))`.

::: ejemplo 5-2-lambda-sin-nombre funciones escritas en el lugar donde se usan
<small>Fuentes: ML-6-ej2, ML-6.15, TSPL-2.8-ej8, DP-Q6.1-6.</small>
:::

- **Una `lambda` es un valor.** `(lambda (x) (* 2 x))` no calcula nada: arma un procedimiento.
  Pasado a `map`, `map` lo aplica a cada elemento; escrito como operador,
  `((lambda (x) (* 2 x)) 21)`, se aplica en el lugar y da 42.
- **El nombre no cambia la función.** `(define doble (lambda (x) (* 2 x)))` liga el nombre `doble`
  al mismo procedimiento; `(define (doble x) (* 2 x))` es la forma corta de escribir lo mismo
  (sección 1.5). Una función que se usa una sola vez no necesita nombre.
- **Varios parámetros.** Con `map` sobre dos listas, la `lambda` recibe un elemento de cada una:
  `(lambda (x y) (+ (* 10 x) y))` junta los dígitos de dos listas en números de dos cifras.
- **Los nombres del lugar.** En `multiplicados-por`, la `lambda` usa `k`, que no es su parámetro
  sino el de la función que la rodea. Es el alcance léxico de la sección 1.7: la `lambda` ve los
  nombres del lugar donde está escrita, y cada llamada a `multiplicados-por` arma una `lambda` con su
  propia `k`.
- **De `valores-absolutos` a `mapeo`.** *The Scheme Programming Language* parte de
  `valores-absolutos`, que aplica `abs` a cada elemento con una recursión propia. Convertir `abs` en
  un parámetro da `mapeo`, el mismo camino de la sección 5.1. Esta vez `mapeo` se define con la
  `lambda` a la vista, `(define mapeo (lambda (f l) …))`, que se lee como la notación de MacLennan:
  `mapeo` es la función que a `f` y a `l` les hace corresponder la lista de los `f` de cada
  elemento.
- **Para qué evitar la recursión propia.** `(mapeo abs l)` dice de un vistazo que a cada elemento se
  le hace lo mismo, y que el resultado tiene el largo de `l`. La recursión de `valores-absolutos`
  dice lo mismo, pero hay que leerla entera para saberlo. La ganancia es la claridad.
- **Una `lambda` que sobra.** `(lambda (x) (abs x))` recibe `x` y llama a `abs` con `x`: es `abs`
  con otro envoltorio. Se pasa `abs` directamente.

Para probar una variante: escribir con `map` y una `lambda` la lista de los cuadrados de una lista,
la de los pares `(x . (* x x))`, y la de las diferencias entre dos listas de números del mismo
largo.

## La receta de abstracción

El consejo de la sección 5.1, «Cómo se abstrae una función», es una receta, la que *How to Design
Programs* aplica en toda su tercera parte. Con funciones que se parecen poco, cada paso pide más
cuidado:

::: tip La receta de abstracción
1. **Comparar.** Escribir dos funciones concretas que se parecen, comprobarlas, y ponerlas una al
   lado de la otra.
2. **Marcar las diferencias.** Encerrar cada lugar donde difieren, sin contar el nombre de la
   función. Si una diferencia es un valor, el parámetro nuevo es un valor; si es una cuenta, el
   parámetro es una función.
3. **Abstraer.** Escribir la función general con un parámetro por cada diferencia, y pasarlo
   también en la llamada recursiva. Escribir su firma: las firmas de las concretas dicen qué tipo
   tiene cada parámetro nuevo.
4. **Comprobar.** Escribir de nuevo las funciones concretas como llamadas a la general, y correr
   sus pruebas de antes: tienen que dar lo mismo.
:::

## Tres sumas y una sumatoria

Las tres funciones siguientes suman entre dos cotas, `a` y `b`: los enteros, los cuadrados, y los
términos de una serie que se acerca a $\pi/8$,

$$
\frac{1}{1 \cdot 3} + \frac{1}{5 \cdot 7} + \frac{1}{9 \cdot 11} + \cdots
$$

::: ejemplo 5-2-sumatoria tres sumas que son casos de una sola función
<small>Fuentes: L6-ej6, L6-ej7, CHI-RAM-3, UA-T2-5.4, 61A-N2, FRSF-fos-combina, TEC-EX-10,
C211-24-Lec16, UCO-T4-EJ2, SICP-ej-sumatoria-general.</small>
:::

**Comparar y marcar.** Las tres tienen la misma forma: si `a` es mayor que `b`, 0; si no, algo que
depende de `a` más la suma desde el siguiente de `a`. Difieren en dos lugares:

| Función | Lo que se suma | El siguiente de `a` |
|---|---|---|
| `suma-de-enteros` | `a` | `(+ a 1)` |
| `suma-de-cuadrados` | `(* a a)` | `(+ a 1)` |
| `suma-de-la-serie` | `(/ 1 (* a (+ a 2)))` | `(+ a 4)` |

Las dos columnas son cuentas que se le hacen a `a`, así que los dos parámetros nuevos son funciones:
`termino`, que da lo que se suma, y `siguiente`, que da el próximo valor.

- **`sumatoria`.** Es la forma común con los dos parámetros: suma `(termino a)` y la sumatoria desde
  `(siguiente a)`. La llamada recursiva pasa `termino` y `siguiente` sin cambios. Es la $\Sigma$ de
  la matemática, $\sum_{i=a}^{b} t(i)$, con el paso como parámetro.
- **Su firma.** `(entero -> numero) entero (entero -> entero) entero -> numero`. Las firmas de las
  tres concretas lo dicen: el término de los enteros devuelve un entero; el de la serie, un
  racional, así que en general devuelve un número.
- **Comprobar.** Las tres sumas, reescritas como llamadas a `sumatoria` con dos `lambda` sin nombre
  cada una, dan lo mismo que antes. La de los enteros usa `(lambda (i) i)`, la función que devuelve
  lo que recibe: no hay nada que sumar más que el índice.
- **Lo que se gana.** Sumas nuevas sin otra recursión: los cubos, los impares (paso 2), y
  `suma-de-valores`, que fija el paso en 1 y deja como parámetro solo la función, como las sumas con
  una función como argumento de las guías. Con los racionales exactos, la serie da fracciones; ocho
  veces la serie de 1 a 1000, 250 términos, queda entre 3,13 y 3,15: la serie converge despacio.
- **Abstraer más.** `acumulado` es el `combina` que usa la cátedra: también la operación y el valor
  de partida son parámetros, y recorre de `n` hasta 1. Con `+` y 0 suma, con `*` y 1 da el
  factorial, con `cons` y `'()` arma la lista. La sección 5.6 lleva esta idea hasta el final con
  `plegar-derecha`, que recorre una lista en lugar de un rango de números.

En un lenguaje sin funciones como valores, como Java en sus primeras versiones, la misma abstracción
pide declarar una interfaz con un método «aplicar» y una clase por cada término; en Scheme, el
término es una `lambda`.

Para probar una variante: con `sumatoria`, sumar los recíprocos de los cuadrados de 1 a 100 (se
acerca a $\pi^2/6$) y comparar con `suma-de-valores`; escribir `producto-entre`, la versión de
`sumatoria` que multiplica, y con ella el factorial.

## Combinar n copias

*Concrete Abstractions* señala una tercera clase de diferencia entre dos funciones. Hasta aquí
cambiaban los valores (el argumento) o la cuenta que se hacía con cada elemento; ahora cambia la
**operación que junta** los resultados.

::: ejemplo 5-2-juntar-copias la potencia, una pila de dibujos y la potencia modular, con una sola función
<small>Fuentes: CA-ej-juntar-copias, MIC-ej-mapcar.</small>
:::

- **Dos funciones de n copias.** `potencia` multiplica `b` por sí mismo `n` veces; `columna` pone
  `n` copias de una figura una debajo de la otra. Una figura es una lista de renglones, así que
  poner una debajo de otra es concatenar. Las dos empiezan en `n` igual a 1, para que no haga falta
  un neutro: con una copia, la copia.
- **Lo que difiere.** La línea recursiva de las dos es «`n − 1` copias juntadas con una más». En una
  se juntan con `*`, en la otra con `append`. Esa operación pasa a ser el parámetro `op` de
  `copias-juntadas`, de firma `(a a -> a) a natural-positivo -> a`: la operación recibe dos cosas de
  la misma clase y devuelve otra de esa clase, como `*` con números y `append` con listas.
- **Otras operaciones.** Con `+`, siete juntado consigo mismo cuatro veces da 28: el producto. Con
  `string-append`, una cadena repetida. Con `max`, el mismo número, porque el máximo de copias
  iguales es la copia.
- **La potencia modular.** Para conocer el resto de $2^{100}$ en la división por 13 no hace falta
  calcular $2^{100}$: alcanza con quedarse con el resto después de cada producto. La operación es
  «multiplicar y quedarse con el resto», y se escribe en el lugar con una `lambda` que usa la `m` del
  parámetro. Si `b` es menor que `m`, los números nunca pasan de $m^2$.

Para probar una variante: juntar copias de una lista con `append`, y de un par con
`(lambda (p q) (cons (+ (car p) (car q)) (+ (cdr p) (cdr q))))`. ¿Qué operación da, con 10 copias de
`'(1)`, la lista `(1 1 1 1 1 1 1 1 1 1)`?

## Insertar a izquierda o a derecha, con una sola función

La sección 3.5 escribió `insertado-a-la-derecha`, y el ejercicio 3-5-06, `insertado-a-la-izquierda`.
*The Little Schemer* las compara en su capítulo 8. Primero pasa la comparación como argumento, como
hizo `quitado-segun` en el ejercicio 5-1-10; después advierte que las dos funciones difieren en
algo más interesante.

::: ejemplo 5-2-insertar-generico la manera de armar el resultado, como argumento
<small>Fuentes: TLS-insert-g, TLS-insertL-f, TLS-mandamiento-9.</small>
:::

- **Una línea distinta.** Las dos recorren la lista igual y comparan igual. Solo cambia lo que hacen
  al encontrar `viejo`: `(cons viejo (cons nuevo resto))` o `(cons nuevo (cons viejo resto))`, con
  `resto` igual a `(cdr l)`.
- **El parámetro es una función de tres argumentos.** Lo que difiere depende de `nuevo`, de `viejo` y
  del resto de la lista, así que el parámetro `armado` los recibe a los tres. `insertado-segun` lo
  llama en la línea donde aparece `viejo`, y lo pasa sin cambios en la llamada recursiva.
- **Con nombre y sin él.** `viejo-primero` y `nuevo-primero` son las dos maneras de armar; con ellas,
  las dos inserciones de antes salen en una línea cada una. Como se usan una sola vez, también se
  pueden escribir en el lugar, con `lambda`.
- **Una manera nueva.** Una `lambda` que pone `nuevo` antes y después de `viejo` da una inserción que
  nadie había escrito. La práctica muestra que otras funciones de los capítulos 3 y 4 salen de
  `insertado-segun` con la función de armar adecuada.

*The Little Schemer* cierra su comparación con el noveno mandamiento: **abstraer los patrones
comunes en una función nueva**. Pasa a ser la séptima de las reglas del curso:

::: tip Reglas de la recursión
Las seis de la sección 4.6, con una séptima:

1. **Una pregunta por cada forma del dato.**
2. **Una llamada recursiva por cada parte del mismo tipo**, que es más chica que el dato.
3. **El caso base devuelve el neutro de la combinación:** 0 para `+`, 1 para `*`, `'()` para `cons`.
4. **Para construir una lista, se describe su primer elemento típico** y se lo agrega con `cons`
   al resultado de la recursión natural.
5. **Los datos compuestos se usan a través de sus selectores**, y se construyen con su constructor.
6. **Se recurre sobre las partes de la misma naturaleza que el todo.**
7. **Los patrones comunes se abstraen en una función nueva.** Cuando dos funciones repiten la misma
   recursión y difieren en una cuenta, la cuenta pasa a ser un parámetro, y la recursión se escribe
   una sola vez.
:::

## `map` en listas anidadas y en árboles n-arios

Las secciones 4.4 y 4.5 recorrieron estructuras con muchos hijos: las listas anidadas, con la
recursión sobre el `car` y sobre el `cdr`, y los árboles n-arios, con dos funciones que se llaman
entre sí, una para el árbol y otra para el bosque de sus hijos. En los dos casos, una parte del
trabajo es recorrer una lista y hacerle lo mismo a cada elemento. Eso lo hace `map`.

::: ejemplo 5-2-map-en-arboles la recursión sobre el bosque, escrita por map
<small>Fuentes: 61A-N5b, L13-ej4, 61A-H5.4, SICP-ej-escalar-arbol.</small>
:::

- **Una lista anidada es una lista.** `cuadrados-profundos`, del ejercicio 4-5-17, tiene tres
  preguntas: lista vacía, primero átomo, primero lista. Con `map`, la función no pregunta por la
  lista vacía ni recorre el `cdr`: `map` lo hace. Solo decide qué hacer con **cada elemento**: un
  número se eleva, otro átomo queda, una sublista se procesa con la misma función.
- **El bosque es una lista.** En la sección 4.4, `cantidad-nodos-bosque` sumaba las cantidades de
  los árboles de un bosque. Con `map`, `(map cantidad-nodos-nario (nodo-hijos a))` da la lista de
  esas cantidades, `(4 1 2)` para el árbol `numeros`, y `(apply + …)` la suma (sección 1.5). La
  cantidad de nodos queda en una línea: uno más la suma de las cantidades de los hijos. La función
  del bosque desaparece, como anunció la sección 4.4.
- **La hoja no necesita una pregunta.** Con una hoja, `map` da `'()`, y `(apply + '())` es 0: el
  neutro de la suma aparece solo. La suma de los valores es igual, con el valor del nodo en lugar del
  1.
- **Cuándo sí.** `max` no tiene neutro: `(apply max '())` es un error. Por eso `altura-nario`
  pregunta si el nodo es una hoja antes de buscar el más alto de los hijos.
- **Listas de listas.** El preorden de cada hijo es una lista, y `map` da la lista de esas listas;
  `(apply append …)` las pega. Así se escriben con `map` los recorridos del ejercicio 4-4-06 y la
  cantidad y los valores de la guía de ocho hijos del ejercicio 4-4-19.
- **Un árbol nuevo.** `cuadrados-nario` arma un nodo con el valor al cuadrado y, como hijos, el `map`
  de sí misma sobre los hijos: un árbol de la misma forma. El árbol `numeros` no cambia.

Las funciones del árbol tienen la misma forma: algo con el valor del nodo, `map` de la misma
función sobre los hijos, y una manera de juntar los resultados. La sección 5.6 abstrae esa forma
en `plegar-arbol`. La de `cuadrados-nario` ya se puede abstraer:

::: ejercicio 5-2-01 arbol-mapeo para árboles n-arios
★ **(2)** **A.** Escribir `arbol-mapeo`, que recibe una función `f` y un árbol n-ario `a`, y devuelve un
árbol de la misma forma con `f` aplicada al valor de cada nodo. Con `map` sobre los hijos, sin una
función aparte para el bosque. **B.** Escribir de nuevo `cuadrados-nario`, del ejemplo, en una
línea, con `arbol-mapeo`. Verificar prueba las dos con varias funciones y con un árbol genealógico,
pero no puede ver si se usó `map` o una función para el bosque.

<small>Fuentes: 61A-H5.5.</small>
:::

[Solución del ejercicio 5-2-01](./soluciones-5-2.md#ejercicio-5-2-01)

## Combinaciones de k elementos

El problema 26 de L-99 pide las combinaciones de `k` elementos de una lista: todas las maneras de
elegir `k`, sin que importe el orden. Las tres combinaciones de 2 elementos de `(a b c)` son
`(a b)`, `(a c)` y `(b c)`. El ejercicio 3-10-17 ya las contó, con `cantidad-de-combinaciones`; aquí
se arman.

::: ejemplo 5-2-combinaciones las combinaciones de k elementos, y mapeo-aplanado
<small>Fuentes: L99-P26 (reescrito), C311-a1-15.</small>
:::

- **Los casos.** Son los de `cantidad-de-combinaciones`. Elegir 0 elementos se puede de una manera,
  la lista vacía: el resultado es `(())`, una lista con una combinación, no `()`, que sería ninguna.
  Elegir uno o más de la lista vacía no se puede: `()`. Si no, las combinaciones se parten en dos
  grupos: las que llevan al primer elemento y las que no lo llevan.
- **Pensar en una capa.** Se supone que la función ya funciona con el resto de la lista. Las que llevan
  al primero son el primero delante de cada combinación de `k − 1` elementos del resto; las que no
  lo llevan son las combinaciones de `k` elementos del resto. Poner el primero delante de cada una
  es `antepuesto-a-cada-una`, del ejercicio 3-3-08, que ahora es un `map` con una `lambda`.
- **La traza de un caso chico.** Para `(combinaciones 2 '(a b c))`, las dos llamadas sobre el resto
  `(b c)` dan:

  | Llamada | Valor | Qué es |
  |---|---|---|
  | `(combinaciones 1 '(b c))` | `((b) (c))` | las de 1 del resto |
  | `(antepuesto-a-cada-una 'a '((b) (c)))` | `((a b) (a c))` | las que llevan `a` |
  | `(combinaciones 2 '(b c))` | `((b c))` | las que no llevan `a` |
  | `(append '((a b) (a c)) '((b c)))` | `((a b) (a c) (b c))` | el resultado |

  Cada llamada hace dos más, como `fibonacci` en la sección 3.10, hasta que `k` llega a 0 o la lista
  se vacía:

```dot
digraph {
  node [shape=box, fontsize=11]
  r [label="(combinaciones 2 '(a b c))"]
  c1 [label="(combinaciones 1 '(b c))"]
  s1 [label="(combinaciones 2 '(b c))"]
  c2 [label="(combinaciones 0 '(c))"]
  s2 [label="(combinaciones 1 '(c))"]
  c3 [label="(combinaciones 1 '(c))"]
  s3 [label="(combinaciones 2 '(c))"]
  r -> c1 [label=" con a"]
  r -> s1 [label=" sin a"]
  c1 -> c2 [label=" con b"]
  c1 -> s2 [label=" sin b"]
  s1 -> c3 [label=" con b"]
  s1 -> s3 [label=" sin b"]
}
```

- **Cuántas son.** Con 10 elementos hay 120 combinaciones de 3, el número combinatorio
  $\binom{10}{3}$, como calculó el ejercicio 3-10-17.
- **`mapeo-aplanado`.** Cuando la función que se aplica a cada elemento devuelve una lista, `map` da
  una lista de listas, y muchas veces se quiere una sola lista. `mapeo-aplanado` aplica la función y
  concatena los resultados. Una lista vacía no agrega nada, así que la función puede descartar un
  elemento devolviendo `'()`: así `mapeo-aplanado` se queda con los números pares de una lista.
  Con las combinaciones de cada tamaño, junta en una sola lista las maneras de elegir uno o dos
  postres.

`mapeo-aplanado` vuelve en la práctica, para el producto cartesiano y los grupos disjuntos, y en la
sección 5.9, donde genera los candidatos de una búsqueda.

Para probar una variante: escribir `combinaciones` sin `antepuesto-a-cada-una`, con el `map` en su
lugar; armar con `mapeo-aplanado` todas las combinaciones de todos los tamaños de `(a b c)`, y
contarlas.

::: haskell
Las funciones sin nombre se escriben con una barra invertida en Haskell, que recuerda a una λ, y con
`fn` en ML o `fun` en OCaml:

```haskell
map (\x -> x + 1) [1, 2, 3]          -- [2,3,4]

sumatoria :: (Integer -> Rational) -> Integer -> (Integer -> Integer) -> Integer -> Rational
sumatoria termino a siguiente b
  | a > b     = 0
  | otherwise = termino a + sumatoria termino (siguiente a) siguiente b

mapeoAplanado :: (a -> [b]) -> [a] -> [b]
mapeoAplanado f xs = concat (map f xs)
```

```ocaml
List.map (fun x -> x + 1) [1; 2; 3]   (* [2; 3; 4] *)
```

En ML estándar, la misma función es `fn x => x + 1`. Las variables de tipo de las firmas del curso
son **tipos paramétricos**: `[a]` es «lista de `a`», `(a, b)` es un par, y `Maybe a` es «un `a`, o
nada», que en Scheme se escribe con `#f` en lugar de nada (`member` devuelve una lista o `#f`). En
Haskell el compilador infiere esos tipos y rechaza `map (\x -> x + 1) ["uno"]` antes de ejecutarlo.
`mapeoAplanado` ya existe en Haskell con el nombre `concatMap`.
:::

## Lo que viene

La práctica empieza con `map` y `lambda`: predecir su valor y escribir expresiones, y clasificar
funciones recursivas según el patrón que siguen. Sigue con la receta de abstracción aplicada a
muchos pares de funciones (sumas, tabulaciones, búsquedas, validadores, el mínimo y el máximo), con
`sumatoria` para integrales y para aproximar $e$, con `copias-juntadas` en versión iterativa y
rápida, y con la pregunta de cuándo conviene abstraer y cuándo no. Termina con `map` en árboles y
listas anidadas, con los subconjuntos, el producto cartesiano y los grupos disjuntos, y con una
búsqueda que recibe qué hacer cuando encuentra y cuando no.

La sección 5.3 da otro paso con las funciones que devuelven funciones: fijar uno de los argumentos
de una función de dos, y ordenar con el comparador como argumento.

Ejercicios de esta sección: [Práctica 5.2](./practica-5-2.md).
