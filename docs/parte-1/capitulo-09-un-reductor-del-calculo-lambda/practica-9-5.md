# Práctica de la sección 9.5

Ejercicios de la sección «[9.5 La forma normal con un tope](./seccion-9-5.md)» del
[capítulo 9](./index.md). El marcado con ★, «La forma normal con un tope», es la quinta etapa del
proyecto y está en el texto de la sección. Los de esta página son variaciones y ampliaciones de la
etapa, ordenadas por dificultad: no hacen falta para seguir con el proyecto, y quedan fuera del
tiempo de la semana. Si sobra tiempo, **9-5-03** se hace en unos quince minutos y deja a la vista
cuándo conviene cada orden: cuántos pasos da cada uno, y cuándo uno llega y el otro no. Las
soluciones, explicadas paso a paso, están en la [página de soluciones](./soluciones-9-5.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Los bloques de código traen las funciones de las etapas anteriores en su solución de referencia: la
interfaz de los términos del ejercicio 6-4-06, los conjuntos de la sección 3.8, `libre-en?` y
`libres` de la etapa 9.2, `nombre-nuevo` y `sustituido` de la 9.3, los redex y los dos pasos de la
9.4, y `forma-normal` y `reduccion` del ★ de esta etapa. Cada enunciado dice qué más trae.

## Dificultad (1)

::: predecir 9-5-03 Normal frente a aplicativo
**(1)** La tabla usa `pasos`, que cuenta cuántos pasos da un término con una estrategia hasta su
forma normal, con a lo sumo `tope` pasos, o devuelve el símbolo `sin-forma-normal` si no llega. Las
definiciones de arriba son el reductor de las etapas 9.3 a 9.5, escrito en pocas líneas sobre las
listas, sin la interfaz de los términos, y `omega` es $\Omega$.

Escribir el valor de cada fila: un número, o `sin-forma-normal`, que es un símbolo que devuelve el
programa y se escribe tal cual. No es la palabra `no-termina`: aquí el programa siempre termina,
gracias al tope. Conviene reducir primero en un papel.

<small>Ejercicio propio del curso, con los términos de las estrategias de la cátedra
(FRSF-lambda-estrategias) y del ejemplo 6-5-estrategias.</small>
:::

[Solución del ejercicio 9-5-03](./soluciones-9-5.md#ejercicio-9-5-03)

::: ejercicio 9-5-02 El ejercicio 2 entero
**(1)** El ejercicio 2 de los parciales de la cátedra da un término y pide, sobre él: (a) sus redex;
(b) la tabla de apariciones libres y ligadas de cada variable; y (c) su reducción hasta la forma
normal, paso a paso, con la estrategia indicada. Antes hay que saber si el texto es un término
válido, que es la pregunta del ejercicio 1 de la Guía 1. Cada parte es una etapa del proyecto. El
bloque trae, además, `texto-del-termino` del ejemplo 6-4-terminos, el lector de la etapa 9.1
(`fichas` y `termino-de-texto`) y `tabla-de-apariciones` del ejercicio 9-2-02.

**A.** Escribir `analisis`, que recibe el texto de un término en la notación de la cátedra, una
estrategia y un tope, y devuelve la lista `(termino redexes tabla reduccion)`:

- `termino`, el término leído, como lista, que responde la pregunta previa: el texto es válido;
- `redexes`, sus redex, en preorden, que es el inciso a;
- `tabla`, su tabla de apariciones, el inciso b, con la cuenta del curso (sección 9.2);
- `reduccion`, el inciso c: su reducción con la estrategia, con a lo sumo `tope` pasos, o
  `sin-forma-normal`.

Si el texto no es un término, la respuesta es `#f`.

**B.** Escribir `reduccion-en-texto`, con los mismos argumentos, que devuelve la reducción como se
escribe en el papel: la lista de los textos de cada término, escritos con `texto-del-termino`;
`sin-forma-normal` si no llega, y `#f` si el texto no es un término.

```scheme sin-ejecutar
(analisis "(λx.z (λx.(x x) λx.(x x)))" paso-normal 10)
; ⇒ (((λ x z) ((λ x (x x)) (λ x (x x))))
;    (((λ x z) ((λ x (x x)) (λ x (x x)))) ((λ x (x x)) (λ x (x x))))
;    ((x 0 4) (z 1 0))
;    (((λ x z) ((λ x (x x)) (λ x (x x)))) z))
(analisis "λx.(x y z)" paso-normal 10)                         ; ⇒ #f
(reduccion-en-texto "(λx.z (λx.(x x) λx.(x x)))" paso-normal 10)
; ⇒ ("(λx.z (λx.(x x) λx.(x x)))" "z")
```

Verificar prueba las dos con cuatro enunciados de parcial propios, en los dos órdenes, con un tope
chico, con $\Omega$ y con textos que no son términos.

<small>Ejercicio propio del curso: el ejercicio 2 de los parciales de la cátedra completo (redex,
tabla y reducción), precedido por la validez del ejercicio 1 de la Guía 1.</small>
:::

[Solución del ejercicio 9-5-02](./soluciones-9-5.md#ejercicio-9-5-02)

## Dificultad (2)

::: ejercicio 9-5-04 Leer un numeral
**(2)** La sección 6.6 leyó los numerales de Church con `como-natural`, que aplica el numeral a la
función que suma uno. Eso sirve con un numeral hecho con `lambda` de Scheme, que es un
procedimiento; un término es una lista, y hay que leerlo mirando su forma. El bloque trae también
los términos `verdadero`, `falso`, `suma`, `producto`, `potencia` (la del ejercicio 6-6-12,
$\lambda m.\lambda n.(n\,m)$) y `es-cero`.

**A.** Escribir `numero-de-numeral`: si un término es un numeral de Church,
$\lambda f.\lambda x.(f\,(f\,\ldots\,x))$, cuántas veces aplica $f$; si no, `#f`. Los dos parámetros
pueden tener cualquier nombre. Si se llaman igual, las apariciones son de la λ de adentro:
$\lambda x.\lambda x.x$ es el cero, y $\lambda x.\lambda x.(x\,x)$ no es un numeral.

**B.** Escribir `numeral-de-numero`, que da el numeral de un natural, con los parámetros `f` y `x`.

**C.** Escribir `booleano-de-termino`: `#t` si un término es el verdadero, $\lambda x.\lambda y.x$,
`#f` si es el falso, $\lambda x.\lambda y.y$, con cualquier nombre en los parámetros; si no, el
símbolo `no-es-booleano`.

**D.** Escribir `calculado`, que recibe una operación (`suma`, `producto` o `potencia`) y dos
naturales `m` y `n`, reduce la operación aplicada a sus numerales en orden normal, con a lo sumo
1000 pasos, y devuelve el número de la forma normal; `#f` si la forma normal no es un numeral o no
se llega.

```scheme sin-ejecutar
(numero-de-numeral '(λ f (λ x (f (f (f x))))))     ; ⇒ 3
(numero-de-numeral '(λ g (λ y y)))                 ; ⇒ 0
(numero-de-numeral '(λ f (λ x (x f))))             ; ⇒ #f
(numeral-de-numero 2)                              ; ⇒ (λ f (λ x (f (f x))))
(booleano-de-termino '(λ a (λ b a)))               ; ⇒ #t
(booleano-de-termino '(λ f (λ x (f x))))           ; ⇒ no-es-booleano
(calculado suma 2 3)                               ; ⇒ 5
(calculado potencia 2 3)                           ; ⇒ 8
```

Verificar prueba `numero-de-numeral` con numerales de otros nombres, con los que devuelve la
potencia y con términos parecidos que no son numerales; la ida y la vuelta del 0 al 12; los
booleanos con nombres cruzados; y las tablas de la suma y del producto calculadas por el programa.

<small>Ejercicio propio del curso: las conversiones `como-…` de la sección 6.6, sobre términos, y las
operaciones del ejercicio 6-6-12, reducidas por el programa.</small>
:::

[Solución del ejercicio 9-5-04](./soluciones-9-5.md#ejercicio-9-5-04)

::: ejercicio 9-5-05 Como en Verificar
**(2)** El motor de las tablas `; comparar: beta` lee más que el reductor de las etapas: números,
que son **constantes** (no se ligan, no se renombran y no se reducen: sin una regla para la suma,
$(+\;3\;5)$ ya está en forma normal), y aplicaciones de más de dos términos,
$(M\;N_1\;N_2\;\ldots)$, que lee **asociadas a la izquierda**, como $((M\;N_1)\;N_2)\;\ldots$ Y
tiene dos topes: 1000 pasos, y 2000 **nodos** en cada término del camino. El bloque trae las etapas
sin `paso-aplicativo`, que aquí no hace falta.

**A.** Escribir `constante?`, que dice si un valor es un número. Después, completar el caso de una
constante, marcado con `...`, en `libre-en?`, `libres`, `sustituido` y `paso-normal`: una
constante no tiene variables, no cambia al sustituir y no tiene ningún paso.

**B.** Escribir `binario`, que escribe cada aplicación de más de dos términos como aplicaciones de
dos, asociadas a la izquierda, en todo el término. Las variables, las constantes y las aplicaciones
de dos quedan como estaban.

**C.** Escribir `cantidad-de-nodos`: una variable o una constante es un nodo, una abstracción es uno
más que su cuerpo, y una aplicación, uno más que sus dos partes.

**D.** Escribir `forma-normal-con-topes`, como `forma-normal` de la etapa, con un segundo tope: si
algún término de la reducción, el primero y el último incluidos, tiene más de `tope-de-nodos`
nodos, la respuesta también es `sin-forma-normal`.

**E.** Escribir `forma-normal-como-verificar`: la forma normal del término pasado a binario, en orden
normal, con 1000 pasos y 2000 nodos.

```scheme sin-ejecutar
(sustituido 7 'x '((+ x) 1))                       ; ⇒ ((+ 7) 1)
(binario '(f a b c))                               ; ⇒ (((f a) b) c)
(binario '(λ x (+ x 5)))                           ; ⇒ (λ x ((+ x) 5))
(cantidad-de-nodos '((λ x x) 3))                   ; ⇒ 4
(forma-normal-con-topes '((λ x (x x)) (((a a) a) a)) paso-normal 10 15)
; ⇒ ((((a a) a) a) (((a a) a) a))
(forma-normal-con-topes '((λ x (x x)) (((a a) a) a)) paso-normal 10 14)
; ⇒ sin-forma-normal
(forma-normal-como-verificar '((λ x (+ x 5)) 3))   ; ⇒ ((+ 3) 5)
```

Verificar prueba cada función por separado, el borde de cada tope (el primer término, uno del medio
y el último), y compara `forma-normal-como-verificar`, salvo el nombre de las variables ligadas, con
las formas normales que da el motor de Verificar a los términos de las tablas `beta` de los
ejercicios 6-6-09, 6-6-12, 6-7-09, 6-6-02 y 6-5-08, y a términos con constantes.

<small>Ejercicio propio del curso, sobre el motor de las tablas de términos del capítulo 6.</small>
:::

[Solución del ejercicio 9-5-05](./soluciones-9-5.md#ejercicio-9-5-05)
