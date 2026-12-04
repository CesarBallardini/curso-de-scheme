---
prev:
  text: "2.6 El modelo de sustitución"
  link: /parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-6
next:
  text: "2.8 Contratos"
  link: /parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-8
---

# 2.7 Razonamiento ecuacional

La sección 2.6 escribió la traza de `(producto-por-sumas 4 3)` como una cadena de igualdades, y esa
cadena justificaba un caso: el de 4 por 3. Esta sección da el paso siguiente: demostrar que una
propiedad vale **para todos los valores**, con letras en lugar de números, como en el álgebra de la
escuela. La herramienta es la que prometió la sección 2.3: reemplazar iguales por iguales. Se puede
usar porque ningún programa de la Parte I asigna, y por eso una expresión vale lo mismo en
cualquier lugar donde aparezca.

Demostrar no reemplaza a probar con ejemplos, pero llega más lejos. Las pruebas de Verificar
comprueban unos valores; una demostración cubre todos, incluidos los que nadie pensó en probar.

::: actividad
Con `(define (doble x) (+ x x))`, ¿vale `(doble (doble n))` lo mismo que `(* 4 n)` para todo número
`n`? Convencerse sin ejecutar nada, escribiendo una cadena de igualdades que vaya de una expresión a
la otra. ¿Qué justifica cada paso? ¿Hizo falta conocer el valor de `n`?
:::

## Ecuaciones entre expresiones

Una **ecuación** entre dos expresiones, `E1 = E2`, dice que las dos valen lo mismo para cualquier
valor de sus nombres libres, cuando las dos tienen valor. Se demuestra con una cadena de
expresiones, cada una igual a la anterior por una razón que se escribe al lado. Las razones son
pocas:

- **una definición**, usada en cualquiera de los dos sentidos: con `(define (doble x) (+ x x))`,
  `(doble e)` es igual a `(+ e e)` para cualquier expresión `e`, y `(+ e e)` es igual a `(doble e)`;
- **una regla de una forma especial**, como las dos del `if`: `(if #f a b) = b`, y
  `(if v a b) = a` si `v` es cualquier otro valor;
- **una primitiva**, aplicada a valores (`(* 3 10) = 30`), o una propiedad conocida de la
  aritmética, como la conmutatividad de la suma;
- **una ley ya demostrada**, como las que vienen en esta sección;
- **el caso supuesto**, cuando la demostración se parte en casos: si en un caso se supone que `c`
  vale `#f`, `c` se puede reemplazar por `#f`.

Las reglas son las del modelo de sustitución, con dos libertades más. Una traza va siempre hacia el
valor, en el orden del intérprete; una demostración puede dar los pasos en cualquier orden, porque
el orden no cambia el valor (sección 2.2), y puede usar una definición al revés, para volver a
armar una llamada. Además, trabaja con nombres que no tienen un valor conocido: `n` es cualquier
número.

La sección 1.5 dejó una propiedad pendiente: `celsius` deshace lo que hace `fahrenheit`. Con las
definiciones de esa sección, para todo número `c`:

```scheme sin-ejecutar
(celsius (fahrenheit c))
= (celsius (+ (* c 9/5) 32))        ; definición de fahrenheit
= (* (- (+ (* c 9/5) 32) 32) 5/9)   ; definición de celsius
= (* (* c 9/5) 5/9)                 ; aritmética: sumar 32 y restar 32
= (* c (* 9/5 5/9))                 ; aritmética: asociatividad del producto
= (* c 1)                           ; una primitiva: (* 9/5 5/9) es 1
= c                                 ; aritmética: 1 es el neutro del producto
```

La cadena no eligió ningún valor de `c`: vale para 37, para −40 y para cualquier otro.

```scheme
(define (fahrenheit c) (+ (* c 9/5) 32))
(define (celsius f) (* (- f 32) 5/9))

(list (celsius (fahrenheit 37))
      (celsius (fahrenheit -40))
      (celsius (fahrenheit 1/3))
      (celsius (fahrenheit 36.6)))
```

La lista vale `(37 -40 1/3 36.60000000000001)`, en Racket con R5RS y en el intérprete de estas
páginas. Con números exactos, la ecuación se cumple; con el inexacto 36.6, no del todo. La
demostración usó la asociatividad del producto, y los números inexactos no la cumplen: cada
operación redondea, y el resultado depende del orden de las cuentas. Las ecuaciones de la
aritmética valen para los números exactos; con los inexactos valen solo aproximadamente, y por eso
las pruebas de los resultados inexactos usan `probar-aprox`.

## Definir con ecuaciones

Una definición como `(define (doble x) (+ x x))` es **explícita**: el nombre que se define está solo
a la izquierda, y la derecha dice cómo calcularlo. Se puede usar como regla de reescritura, y la
regla 4 de la sección 2.6 hace justamente eso. Una definición **implícita**, en cambio, da unas
ecuaciones que lo definido tiene que cumplir, y en las que aparece mezclado con otras cosas. En
álgebra, $2a = a + 3$ define $a$ de manera implícita: para saber cuánto vale, hay que resolver la
ecuación, y la solución, $a = 3$, es la definición explícita.

Con las funciones pasa lo mismo. Los conectivos de la sección 2.5 se definen aquí otra vez, ahora con
`if`, y la implicación por composición, como allí. Las dos ecuaciones que siguen la definen de manera
implícita:

$$
\begin{aligned}
p \land (p \Rightarrow q) &= p \land q \\
\lnot p \land (p \Rightarrow q) &= \lnot p
\end{aligned}
$$

La primera dice que, si `p` es verdadero, la implicación vale lo mismo que `q`; la segunda, que si
`p` es falso, la implicación es verdadera. Ninguna dice cuánto vale `(implica #t #f)`: hay que
despejarlo.

::: ejemplo 2-7-implicacion-implicita la implicación y sus dos ecuaciones
<small>Fuentes: ML-1-ej7, DP-Q3.3-3.</small>
:::

- **Los conectivos con `if`.** `(y p q)` es `(if p q #f)`: si `p` es falso, la conjunción es falsa
  sin mirar `q`, y si es verdadero, vale lo que valga `q`. `o` y `no` siguen la misma idea. Sobre
  booleanos dan los mismos valores que los de la sección 2.5, y tienen la ventaja de que sus
  ecuaciones salen directamente de la regla del `if`. Las tres primeras formas del archivo las
  muestran:

  ```scheme sin-ejecutar
  (no #t) = #f        (y #t q) = q        (o #t q) = #t
  (no #f) = #t        (y #f q) = #f       (o #f q) = q
  ```

  Son las **ecuaciones de los conectivos**. `(y #t q) = q` vale para cualquier `q`, aunque no sea un
  booleano: por eso la segunda forma del archivo devuelve el símbolo `q`.
- **Las ecuaciones, como pruebas.** `cumple-la-primera?` y `cumple-la-segunda?` comparan los dos
  lados de cada ecuación para unos `p` y `q` dados. Con `map` sobre las cuatro filas de una tabla
  de verdad, las dos dan `(#t #t #t #t)`: `implica` cumple las dos ecuaciones en todos los casos.
  Con booleanos, cuatro filas son todos los casos, así que esta comprobación ya es una
  demostración, por enumeración.
- **La demostración con letras.** Se demuestra la primera ecuación, partiendo en dos casos según `p`.
  Si `p` es `#t`:

  ```scheme sin-ejecutar
  (y #t (implica #t q))
  = (implica #t q)          ; ecuación de y: (y #t q) = q
  = (o (no #t) q)           ; definición de implica
  = (o #f q)                ; ecuación de no
  = q                       ; ecuación de o: (o #f q) = q
  = (y #t q)                ; ecuación de y, al revés
  ```

  Si `p` es `#f`, los dos lados valen `#f` por la ecuación `(y #f q) = #f`, sin desarrollar nada:
  `(y #f (implica #f q)) = #f = (y #f q)`. Los dos casos cubren todos los booleanos, y `q` quedó
  como letra en los dos: la ecuación vale para todo `p` y todo `q`. Las formas del archivo que
  siguen recorren el caso `p` verdadero con `q` falso; todas valen `#f`. La segunda ecuación es el
  ejercicio 2-7-07.
- **Un candidato que no cumple.** Si se propone `(o p q)` como implicación, la primera ecuación
  falla en la fila `(#t #f)`: `(y #t (o #t #f))` vale `#t` y `(y #t #f)` vale `#f`. Las ecuaciones
  funcionan como una **especificación**: dicen qué tiene que cumplir la función sin decir cómo se
  calcula, y descartan los candidatos equivocados. El ejercicio 2-7-15 muestra que, de las dieciséis
  funciones de dos booleanos, solo una las cumple.
- **El dominio.** Las ecuaciones hablan de booleanos. `(implica 7 #f)` vale algo con estas
  definiciones, porque `if` acepta cualquier condición, pero ninguna ecuación dice nada de ese
  valor. El `no` de la sección 2.5, definido por enumeración, no tenía cláusula para 7, y estaba
  bien que no la tuviera: fuera del dominio no hay un caso general que tenga sentido.

Para probar una variante: definir `(equivale p q)` como `(y (implica p q) (implica q p))` y
comprobar con `map` sobre `filas` que cumple `(equivale p p) = #t`; escribir la demostración de esa
ecuación con letras, por casos según `p`.

Una definición explícita es un programa; una implícita es una especificación. Pasar de una a otra
es resolver ecuaciones, como en álgebra, y esa es una de las promesas de la programación funcional:
del enunciado al programa por un camino que se puede justificar paso a paso.

## Una ley del `if`

MacLennan mira el condicional como una función de tres argumentos, con dos ecuaciones: `(if #f a b)`
vale `b`, y `(if v a b)` vale `a` para cualquier otro valor `v`. En Scheme, `if` es una forma
especial y no un procedimiento (sección 2.6), pero las dos ecuaciones valen igual, y con ellas se
demuestran **leyes**: ecuaciones que valen para cualquier valor de sus letras.

Una ley útil dice que un procedimiento se puede sacar afuera de un `if`, o meter adentro de sus dos
ramas:

$$
(f\ (\mathtt{if}\ c\ a\ b)) = (\mathtt{if}\ c\ (f\ a)\ (f\ b))
$$

::: ejemplo 2-7-ley-del-si la ley del if
<small>Fuente: ML-2-ej1.</small>
:::

- **Las dos ecuaciones del `if`.** Las tres primeras formas: con `#f`, la alternativa; con `#t` y con
  0, la consecuencia. En Scheme todo valor que no es `#f` cuenta como verdadero, también el 0.
- **La demostración, por casos.** La condición `c` vale `#f` o vale otra cosa. Si vale otra cosa,
  en el lado izquierdo el `if` de adentro vale `a`, y en el derecho el `if` vale `(f a)`:

  ```scheme sin-ejecutar
  (f (if c a b))
  = (f a)                   ; regla del if con condición verdadera, dentro de la llamada

  (if c (f a) (f b))
  = (f a)                   ; regla del if con condición verdadera
  ```

  Los dos lados llegan a la misma expresión, así que son iguales. El primer paso se da **adentro**
  de la llamada a `f`, sin aplicar `f`: en una demostración se puede reescribir cualquier
  subexpresión, como en álgebra. El caso falso es el ejercicio 2-7-01.
- **Con números.** Con `u` igual a 7 y `v` igual a 4, `(cuadrado (if (> u v) u v))` y
  `(if (> u v) (cuadrado u) (cuadrado v))` valen 49, y con la condición al revés los dos valen 16.
- **De derecha a izquierda.** Leída al revés, la ley simplifica:
  `(if (> u v) (cuadrado u) (cuadrado v))` escribe dos veces el cuadrado, y es igual a
  `(cuadrado (if (> u v) u v))`, que es `(cuadrado (max u v))`.
- **La rama descartada.** `(cuadrado (if (> 3 2) 5 (car '())))` vale 25 aunque `(car '())` es un
  error: el `if` no evalúa la rama que no elige, de ninguno de los dos lados. La ley sigue valiendo.
- **Cuándo no vale.** `f` tiene que ser un procedimiento. Si es una forma especial, como `if` o
  `and`, no hay ley: sus partes no se evalúan como argumentos. Y si `c` no tiene valor (un error, o
  un cálculo que no termina), ninguno de los dos lados lo tiene; la ley habla solo de los casos en
  que los dos lados valen algo.
- **Con otros procedimientos.** Las cuatro últimas formas aplican la ley con «sumar 1» y con `car`.

Para probar una variante: con `(define (signo-de x) (if (< x 0) -1 1))`, comprobar que
`(* 5 (signo-de -3))` vale lo mismo que `(if (< -3 0) (* 5 -1) (* 5 1))`, y escribir los pasos que
llevan de una expresión a la otra, con la ley y con la definición de `signo-de`.

::: predecir 2-7-01 La ley del if, caso falso
★ **(1)** Completar la demostración de la ley para el caso en que `c` vale `#f`. Cada fila de las dos
primeras tablas es un paso: elegir lo que lo justifica, o «no vale» si el paso es falso. La primera
tabla es la demostración con letras; la segunda, la misma con un procedimiento concreto, `triple`,
y unos valores.

<small>Fuente: ML-2.1.</small>
:::

[Solución del ejercicio 2-7-01](./soluciones-2-7.md#ejercicio-2-7-01)

## Las leyes de los pares

La sección 1.3 presentó `cons`, `car` y `cdr` por dos igualdades. Escritas como ecuaciones, junto
con una tercera, son las **leyes de los pares**:

```scheme sin-ejecutar
(car (cons a b)) = a                  ; ley del car
(cdr (cons a b)) = b                  ; ley del cdr
(cons (car p) (cdr p)) = p            ; ley del rearmado, si p es un par
```

Las acompañan las ecuaciones de las preguntas: `(pair? (cons a b)) = #t`, `(null? (cons a b)) = #f`
y `(null? '()) = #t`. Y la **notación de listas** (sección 1.3): una lista citada que no es vacía es
el `cons` de su primer elemento y de la lista citada del resto, `'(7 4 9) = (cons 7 '(4 9))`.

::: ejemplo 2-7-leyes-de-los-pares las leyes de los pares
<small>Fuentes: ML-2.21, MIC-ej-estatico-dinamico.</small>
:::

- **Las dos primeras leyes**, comprobadas con un símbolo y una cadena. Valen para cualquier `a` y
  cualquier `b`: un par acepta valores de cualquier tipo.
- **El rearmado.** Con `p` igual a `(3 . 8)`, `(cons (car p) (cdr p))` es **igual** a `p`:
  `equal?` da `#t`. Pero no es **el mismo** par: `eq?` da `#f`, porque cada `cons` arma un par nuevo
  (sección 1.3). La ecuación habla del valor, y para el valor no importa en qué lugar de la memoria
  está guardado: es la diferencia entre igualdad e identidad de la sección 2.3, que en la Parte I no
  cambia nada, porque ningún programa modifica un par.
- **La condición.** La tercera ley pide que `p` sea un par. Con `'()`, el lado izquierdo es
  `(cons (car '()) (cdr '()))`, que es un error: `car` no tiene ecuación para la lista vacía.
- **El primero de una lista literal, sin ejecutar nada:**

  ```scheme sin-ejecutar
  (car '(7 4 9))
  = (car (cons 7 '(4 9)))   ; notación de listas
  = 7                       ; ley del car
  ```

  Dos pasos, y ninguno necesitó saber cómo guarda el intérprete una lista. Lo mismo vale para
  cualquier lista literal que no sea vacía: su `car` es el primer elemento escrito. Las formas del
  archivo comprueban cada paso.
- **La lista entera como cadena de `cons`.** Si la notación se aplica también al resto, y al resto
  del resto, `'(7 4 9)` es `(cons 7 (cons 4 (cons 9 '())))`. Con las leyes del `car` y del `cdr`,
  `(car (cdr …))` es el segundo elemento, 4: es la forma de los diagramas de cajas y punteros de la
  sección 1.3, escrita como ecuación.

Para probar una variante: escribir la cadena de igualdades de `(car (cdr '(7 4 9)))`, con una
justificación por paso, y comprobar cada paso en el bloque del ejemplo.

::: haskell
En Haskell y en ML, las leyes de los pares son la definición misma de los selectores, escrita como
ecuaciones sobre la forma del dato. El patrón `(x:_)` dice «una lista armada con `:`», que es el
`cons` de Haskell:

```haskell
primero :: [a] -> a
primero (x:_) = x

resto :: [a] -> [a]
resto (_:xs) = xs
```

```ocaml
let primero (x :: _) = x
```

Hay una diferencia con Scheme en el momento en que se detecta un error. `(car 5)` es un error que
Scheme encuentra **al evaluar** la expresión: el chequeo es **dinámico**. En Haskell o en ML,
`primero 5` no llega a ejecutarse: el sistema de tipos lo rechaza **antes**, porque 5 no es una
lista, y el chequeo es **estático**. `primero []`, en cambio, es un error al ejecutar también en
Haskell: el tipo no dice si la lista es vacía. La sección 2.8 vuelve sobre los tipos.
:::

Las leyes no dicen qué **es** un par, sino cómo se comportan `cons`, `car` y `cdr` juntos. Cualquier
otra cosa que se comporte igual sirve como par, aunque no use `cons` en absoluto. El ejercicio que
sigue arma pares con procedimientos.

::: ejercicio 2-7-02 Un par hecho de procedimientos
★ **(1)** `(par a b)` devuelve un procedimiento que, aplicado a `#t`, vale `a`, y aplicado a `#f`,
vale `b`; `primero` y `segundo` le preguntan con `#t` y con `#f`. Escribir la traza de
`(primero (par 1 2))` como una lista de expresiones citadas, como en el ejercicio 2-6-01: una línea
por paso, con las reglas de la sección 2.6.

<small>Fuente: CA-6.8.</small>
:::

::: predecir 2-7-02 Un par hecho de procedimientos
Después, demostrar que este par cumple las dos primeras leyes, con `primero` en el lugar de `car` y
`segundo` en el de `cdr`, para cualquier `x` y cualquier `s`: elegir lo que justifica cada paso.
:::

[Solución del ejercicio 2-7-02](./soluciones-2-7.md#ejercicio-2-7-02)

Lo que importa de un par es que cumpla sus leyes, y no cómo está hecho. La sección 2.8 llama a esto
el **contrato de un tipo**, y la sección 6.6 arma los pares del cálculo lambda con esta misma idea.

## Una capa, con ecuaciones

En la sección 2.6, la cadena de igualdades de `(producto-por-sumas 4 3)` justificaba un caso, y la
sección 1.8 pedía confiar en la llamada recursiva: «pensar en una capa». Con ecuaciones, esa
confianza se escribe. `suma-hasta`, de la sección 1.8, suma los naturales de 1 a `n`, y la fórmula
de Gauss dice que esa suma es $n(n+1)/2$. Que la función y la fórmula coinciden se razona así:

- **El caso base.** `(suma-hasta 0)` es 0 por la definición, y la fórmula da $0 \cdot 1 / 2 = 0$.
- **Una capa.** Se supone que la llamada recursiva cumple la fórmula: `(suma-hasta (- n 1))` es
  $(n-1)n/2$. Entonces:

  $$
  \texttt{(suma-hasta n)} = n + \frac{(n-1)\,n}{2} = \frac{2n + n^2 - n}{2} = \frac{n(n+1)}{2}
  $$

  La primera igualdad es la definición, con la suposición en el lugar de la llamada recursiva; las
  demás, álgebra.

Las dos partes juntas dicen: si la fórmula vale para `n - 1`, vale para `n`; y vale para 0. Por eso
vale para 1, para 2, y para todo natural. Que este razonamiento es una demostración, y no solo una
manera de convencerse, es el **principio de inducción**, de la sección 6.8.

```scheme
(define (suma-hasta n)
  (if (= n 0)
      0
      (+ n (suma-hasta (- n 1)))))

(map (lambda (n) (= (suma-hasta n) (/ (* n (+ n 1)) 2)))
     '(0 1 2 10 100))
```

Vale `(#t #t #t #t #t)`. La comprobación mira cinco valores; la demostración, todos.

## Las justificaciones, en una tabla

| Justificación | Qué permite | Ejemplo |
|---|---|---|
| Una definición | Reemplazar una llamada por el cuerpo, o el cuerpo por la llamada | `(doble e) = (+ e e)` |
| La regla del `if` | Quedarse con una rama según la condición | `(if #f a b) = b` |
| Una primitiva o la aritmética | Calcular con valores, o usar una propiedad de la operación | `(* 9/5 5/9) = 1` |
| Una ley demostrada | Usar una ecuación ya probada, en cualquier sentido | `(car (cons a b)) = a` |
| El caso supuesto | Reemplazar una letra por el valor que tiene en ese caso | `c` por `#f` |
| Una capa | Suponer que la llamada recursiva cumple la propiedad | `(suma-hasta (- n 1))` por $(n-1)n/2$ |

Ejercicios de esta sección: [Práctica 2.7](./practica-2-7.md).
