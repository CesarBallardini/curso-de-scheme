---
prev:
  text: "2.5 Definir funciones"
  link: /parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-5
next:
  text: "2.7 Razonamiento ecuacional"
  link: /parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-7
---

# 2.6 El modelo de sustitución

Las secciones anteriores ya calcularon a mano. La 2.2 redujo `(cuadrado (+ 4 5))` por tres caminos,
y la 2.5 calculó `(implica #f #t)` reemplazando la llamada por el cuerpo de la función. Cada paso
parecía obvio, pero ninguno tenía una regla escrita. Esta sección escribe esas reglas y las numera.
Con ellas, una evaluación entera se escribe como una lista de pasos, la **traza**, en la que cada
paso dice qué regla usó.

Las reglas forman un **modelo**: una descripción del cálculo que se puede seguir con lápiz y papel, y
que predice el valor que devuelve el intérprete. No dice cómo trabaja el intérprete por dentro, que
no copia cuerpos ni reescribe expresiones. Dice qué valor tiene que dar, y alcanza para todos los
programas de la Parte I, porque ninguno asigna. Al final de la sección se ve dónde deja de servir.

::: actividad
Antes de leer las reglas, calcular a mano `(promedio 7 (cuadrado 3))`, con
`(define (promedio a b) (/ (+ a b) 2))` y el `cuadrado` de siempre. Escribir una línea por paso.
¿Qué se calculó primero, el promedio o el cuadrado? ¿Se podía empezar por el otro? ¿Cuántos pasos
hicieron falta? Comparar la lista con la de otra persona: ¿son iguales?
:::

## Las reglas

Una expresión de Scheme es un valor, un nombre, una forma especial o una combinación, que es una
aplicación con su operador y sus operandos (sección 1.4). Hay una regla para cada clase, y en cada
paso se elige una parte de la expresión que alguna regla puede reescribir:

1. **Un valor vale por sí mismo.** Un número, un booleano, una cadena, un carácter o una lista citada
   ya son su valor: no hay nada que reescribir.
2. **Un nombre se reemplaza por su valor.** El valor es el que le dio su `define`. El nombre de una
   primitiva, como `+`, vale el procedimiento primitivo; el nombre de un procedimiento definido
   vale su `lambda`.
3. **Aplicar una primitiva.** Una combinación cuyo operador es una primitiva y cuyos operandos ya
   son valores se reemplaza por el resultado: `(* 4 4)` por 16, `(car '(2 5))` por 2.
4. **Aplicar una `lambda`.** Una combinación cuyo operador es una `lambda` se reemplaza por el
   cuerpo de la `lambda`, con cada **argumento nominal** (el nombre que la `lambda` declara)
   sustituido por el **argumento efectivo** que le corresponde (el operando de la combinación). La
   regla tiene dos variantes:
   - **aplicativa:** los operandos se evalúan antes, así que los argumentos efectivos son valores;
   - **normal:** los operandos se sustituyen tal como están, sin evaluar.
5. **Una forma especial tiene su propia regla.** No es una combinación, así que no evalúa todas sus
   partes. La de `if`: primero se evalúa la condición; después, `(if #f a b)` se reemplaza por `b`,
   y un `if` cuya condición es cualquier otro valor, por `a`.

Scheme usa la variante aplicativa: el informe R5RS dice que los operandos se evalúan antes de llamar
al procedimiento, aunque no dice en qué orden. Los nombres «argumento nominal» y «argumento efectivo»
son los de la cátedra; otros textos dicen «parámetro formal» y «parámetro real». La regla 4 es la
que el capítulo 6 llama **regla β** en el cálculo lambda: $((\lambda x.M)\,N) \to_\beta [N/x]M$,
que se lee «el cuerpo $M$, con $N$ en el lugar de $x$».

::: ejemplo 2-6-reglas las reglas, paso a paso
<small>Fuentes: UA-T2-1.4, L4-ej1, L3-ej1, L3-ej2, V-1B, FRSF-lambda-regla-beta, 61A-L8.4, DP-Q5.1-9,
SICP-ej-sustitucion-dos-ordenes.</small>
:::

El archivo tiene las definiciones del programa y, después, los pasos de cinco trazas, cada uno como
una expresión que se puede ejecutar. Todas las expresiones de una traza valen lo mismo: es lo que
garantiza el modelo, y es lo que comprueba cada `; ⇒` del archivo.

- **Una regla por paso.** La primera traza es la de `(cuadrado (- 7 3))`. El operando no es un
  valor, así que la variante aplicativa lo evalúa primero; después, el nombre `cuadrado` se
  reemplaza por la `lambda` que lo define, y se aplica:

  ```scheme sin-ejecutar
  (cuadrado (- 7 3))
  = (cuadrado 4)                  ; regla 3: (- 7 3) es 4
  = ((lambda (x) (* x x)) 4)      ; regla 2: el valor de cuadrado
  = (* 4 4)                       ; regla 4: x es el nominal, 4 el efectivo
  = 16                            ; regla 3
  ```

  El signo `=` dice que las dos expresiones valen lo mismo. En las trazas que siguen, el paso de la
  regla 2 con el nombre de un procedimiento y el de la regla 4 se escriben juntos, en un solo
  paso citado como regla 4: de `(cuadrado 4)` se pasa directamente a `(* 4 4)`.
- **Un nombre que no es un procedimiento.** `lado` vale 5, así que `(cuadrado lado)` es
  `(cuadrado 5)` por la regla 2, antes de aplicar nada.
- **Orden aplicativo.** La traza de la actividad, con las definiciones del archivo:

  ```scheme sin-ejecutar
  (promedio 7 (cuadrado 3))
  = (promedio 7 (* 3 3))          ; regla 4, en el operando
  = (promedio 7 9)                ; regla 3
  = (/ (+ 7 9) 2)                 ; regla 4: a es 7, b es 9
  = (/ 16 2)                      ; regla 3
  = 8                             ; regla 3
  ```

  El promedio no se puede aplicar mientras su segundo operando no sea un valor: por eso el cuadrado
  va primero. En la regla 4, cada aparición de `a` en el cuerpo de `promedio` se reemplaza por 7 y
  cada aparición de `b` por 9; el resto del cuerpo, `/`, `+` y `2`, queda como está.
- **Orden normal.** La misma expresión, con la otra variante de la regla 4: el promedio se aplica
  primero, con `(cuadrado 3)` sin evaluar como argumento efectivo.

  ```scheme sin-ejecutar
  (promedio 7 (cuadrado 3))
  = (/ (+ 7 (cuadrado 3)) 2)      ; regla 4, normal: b es (cuadrado 3)
  = (/ (+ 7 (* 3 3)) 2)           ; regla 4
  = (/ (+ 7 9) 2)                 ; regla 3
  = (/ 16 2)                      ; regla 3
  = 8                             ; regla 3
  ```

  El valor es el mismo, como prometía la sección 2.2: en una expresión sin efectos, el orden no
  cambia el valor. El trabajo sí puede cambiar. En orden normal, `(cuadrado (- 7 3))` copia el
  operando sin calcular, `(* (- 7 3) (- 7 3))`, y la resta se hace dos veces: es el segundo camino
  de la sección 2.2. Los dos órdenes vuelven en la sección 6.1, donde el normal es el que termina en
  más casos.
- **La regla del `if`.** `(absoluto -6)` aplica `absoluto`, y su cuerpo es un `if`:

  ```scheme sin-ejecutar
  (absoluto -6)
  = (if (< -6 0) (- -6) -6)       ; regla 4
  = (if #t (- -6) -6)             ; regla 3, solo en la condición
  = (- -6)                        ; regla 5: la condición no es #f
  = 6                             ; regla 3
  ```

  La alternativa, `-6`, no se evaluó: la regla 5 tira la rama que no se elige sin mirarla. Por eso
  la última forma del archivo, `(if (> 3 2) 'si (/ 1 0))`, vale `si`, sin dividir por cero. Si `if`
  fuera un procedimiento, la regla 4 aplicativa evaluaría sus tres operandos antes de elegir, como
  pasaba con la función `y` de la sección 2.5. Y el factorial no terminaría nunca: con 0, el `if`
  calcularía también la rama recursiva, `(* 0 (factorial -1))`, y así para siempre.

Para probar una variante: escribir la traza de `(promedio (cuadrado 2) (cuadrado 4))` en los dos
órdenes y contar los pasos de cada una; agregar al archivo una forma por paso y comprobar que todas
valen 10.

### Las otras formas especiales

Cada forma especial tiene su regla, que dice qué partes se evalúan y en qué orden:

- **`cond`** se reescribe cláusula por cláusula. Se evalúa la condición de la primera: si vale `#f`,
  la cláusula se tacha; si vale otra cosa, el `cond` entero se reemplaza por la expresión de esa
  cláusula. Una cláusula `else` se cumple siempre.
- **`let`** es una `lambda` aplicada (sección 1.7): `(let ((x 3)) (* x x))` se reescribe como
  `((lambda (x) (* x x)) 3)`, y sigue por la regla 4.
- **`define`** no tiene valor: agrega un nombre a los que la regla 2 conoce.
- **`and`** y **`or`** evalúan sus partes de izquierda a derecha y se detienen apenas conocen el
  resultado (sección 1.4). Escribir sus reglas es el ejercicio 2-6-21.

```scheme
(list (let ((x 3)) (* x x))
      ((lambda (x) (* x x)) 3)
      (cond ((> 1 2) 'primera) ((> 2 1) 'segunda) (else 'tercera)))
```

La lista vale `(9 9 segunda)`: el `let` y la `lambda` aplicada son la misma expresión, y el `cond`
tacha la primera cláusula y se queda con la segunda, sin mirar la tercera.

::: haskell
Haskell evalúa en **orden normal**: un argumento se sustituye sin calcular, y se calcula solo
cuando hace falta su valor. Para no repetir el trabajo, las copias de un mismo argumento se
**comparten**: cuando una se calcula, todas quedan calculadas. Con
`cuadrado x = x * x`, la expresión `cuadrado (4 + 5)` hace la suma una sola vez. Esa evaluación se
llama **perezosa**: la sección 6.1 la presenta, y la 6.2 la escribe en Scheme con `delay` y `force`.

```haskell
cuadrado :: Integer -> Integer
cuadrado x = x * x

primero :: Integer -> Integer -> Integer
primero x y = x

-- primero 3 (div 1 0) vale 3: el segundo argumento nunca se calcula.
```

ML, como Scheme, evalúa en **orden aplicativo**. En OCaml, `primero 3 (1 / 0)` da el error de la
división antes de entrar en `primero`:

```ocaml
let primero x y = x

(* primero 3 (1 / 0) lanza Division_by_zero. *)
```
:::

Las reglas permiten seguir cualquier traza, y también decir qué regla justifica cada paso de una
traza ya escrita.

::: predecir 2-6-02 ¿Qué regla se usa?
★ **(2)** Tres programas cortos, y la traza de una expresión de cada uno. Cada fila es un paso: la
expresión a la izquierda de la flecha se reescribe como la de la derecha. Elegir en el menú la regla
que se usa en ese paso.

```scheme sin-ejecutar
; Primer programa
(define iva 21/100)
(define (con-iva precio) (+ precio (* precio iva)))

; Segundo programa
(define (tarifa edad)
  (cond ((< edad 12) 500)
        ((< edad 65) 900)
        (else 450)))

; Tercer programa
(define doble (lambda (x) (* 2 x)))
```

<small>Fuentes: CS2500-S23-HW3-2, PLLC-ej-solidez.</small>
:::

[Solución del ejercicio 2-6-02](./soluciones-2-6.md#ejercicio-2-6-02)

## La traza como cadena de igualdades

Una traza de una función recursiva repite las mismas reglas, llamada tras llamada. El producto de
naturales del ejercicio 2-5-12 se define con sumas: multiplicar `a` por `b` es sumar `a` al producto
de `a` por `b - 1`, y multiplicar por 0 da 0.

::: ejemplo 2-6-producto-por-sumas el producto de 4 por 3
<small>Fuentes: ML-1-ej6, TLS-4.60-4.73.</small>
:::

- **La primera llamada, regla por regla.** `producto-por-sumas` tiene un `if` en el cuerpo, y su
  llamada recursiva recibe `(predecesor b)`, que también es una aplicación:

  ```scheme sin-ejecutar
  (producto-por-sumas 4 3)
  = (if (zero? 3) 0 (suma-por-sucesor 4 (producto-por-sumas 4 (predecesor 3))))  ; regla 4
  = (if #f 0 (suma-por-sucesor 4 (producto-por-sumas 4 (predecesor 3))))         ; regla 3
  = (suma-por-sucesor 4 (producto-por-sumas 4 (predecesor 3)))                    ; regla 5
  = (suma-por-sucesor 4 (producto-por-sumas 4 (- 3 1)))                           ; regla 4
  = (suma-por-sucesor 4 (producto-por-sumas 4 2))                                 ; regla 3
  ```

  Cinco pasos para bajar de 3 a 2. La suma de afuera no se puede aplicar todavía: su segundo
  operando no es un valor. Queda **pendiente**.
- **La traza entera.** Cada llamada repite los mismos cinco pasos, así que la traza larga se
  resume en una línea por llamada:

  ```scheme sin-ejecutar
  (producto-por-sumas 4 3)
  = (suma-por-sucesor 4 (producto-por-sumas 4 2))
  = (suma-por-sucesor 4 (suma-por-sucesor 4 (producto-por-sumas 4 1)))
  = (suma-por-sucesor 4 (suma-por-sucesor 4 (suma-por-sucesor 4 (producto-por-sumas 4 0))))
  = (suma-por-sucesor 4 (suma-por-sucesor 4 (suma-por-sucesor 4 0)))
  = (suma-por-sucesor 4 (suma-por-sucesor 4 4))
  = (suma-por-sucesor 4 8)
  = 12
  ```

  En la cuarta línea, el `if` de `(producto-por-sumas 4 0)` elige la consecuencia, 0, y no hay más
  llamadas. Desde ahí, las sumas pendientes se resuelven de adentro hacia afuera. Cada
  `suma-por-sucesor` es también recursiva, y su traza tiene sus propios pasos; aquí se la usa como
  ya probada (ejercicio 2-5-12), y se escribe solo su resultado.
- **La forma de la traza.** La expresión **crece** mientras hay llamadas, una suma pendiente más por
  cada una, y después **se achica**. El ancho máximo, tres sumas pendientes, es el segundo
  argumento: `(producto-por-sumas 4 100)` dejaría cien.
- **Una cadena de igualdades.** Si se escribe cada línea con `+` y `*`, la traza dice esto:

  $$
  4 \times 3 = 4 + 4 \times 2 = 4 + (4 + 4 \times 1) = 4 + (4 + (4 + 4 \times 0))
  = 4 + (4 + (4 + 0)) = 12
  $$

  Cada igualdad es una de las dos ecuaciones que definen la función, $a \times 0 = 0$ y
  $a \times b = a + a \times (b - 1)$, usadas de izquierda a derecha. Las formas del archivo que
  siguen a la traza la comprueban. *The Little Schemer* lo dice así: la misma técnica sirve para
  escribir una función y para **justificarla**. La cadena muestra que `producto-por-sumas` suma 4
  tres veces, que es lo que significa multiplicar por 3.
- **Una capa alcanza.** La cadena justifica un caso, el de 4 por 3. Para todos a la vez se piensa
  en una sola capa, como en la cadena de papel de la sección 1.8: si la llamada recursiva da bien el
  producto de `a` y `b - 1`, sumarle `a` da $a + a(b - 1) = ab$, que es el producto de `a` y `b`.
  Las dos últimas formas del archivo lo comprueban con 4 y 3. Que esa confianza esté justificada
  para todos los naturales es una demostración por **inducción**, que llega en la sección 6.8.

Para probar una variante: escribir la traza resumida de `(producto-por-sumas 3 4)` y comparar su
ancho con la de `(producto-por-sumas 4 3)`; cambiar el orden de los argumentos de
`suma-por-sucesor` en `producto-por-sumas` y comprobar que la traza cambia, pero el valor no.

::: ejercicio 2-6-01 La traza de 3 por 5
★ **(1)** Escribir la traza resumida de `(producto-por-sumas 3 5)`, como en el ejemplo: una línea
por cada llamada a `producto-por-sumas` que se desarrolla, y una por cada suma pendiente que se
resuelve. La traza va en `traza`, como una lista de expresiones citadas, de la llamada al número.
Cada paso se puede comprobar antes de Verificar: sin la comilla, tiene que valer 15.

<small>Fuente: ML-1.5.</small>
:::

[Solución del ejercicio 2-6-01](./soluciones-2-6.md#ejercicio-2-6-01)

## La traza de una lista

Con una lista pasa lo mismo que con un natural. `cuadrados` es uno de los moldes de recursión de la
cátedra, el que **transforma** cada elemento de una lista. El capítulo 3 lo enseña a escribir
(sección 3.5); aquí solo se lee la definición y se sigue su traza.

::: ejemplo 2-6-traza-de-una-lista los cuadrados de una lista
<small>Fuentes: FRSF-rkt01-molde3, RFSE-ej-factorial-traza.</small>
:::

- **Qué calcula.** `(cuadrados '(2 5 3))` vale `(4 25 9)`: la lista de los cuadrados, en el mismo
  orden. El `cond` hace las dos preguntas de una lista (sección 1.8): si es vacía, la respuesta es
  la lista vacía; si no, el cuadrado del primero va delante de los cuadrados del resto.
- **Las listas de la traza van citadas.** El REPL escribe `(5 3)`, pero dentro de un paso hay que
  escribir `'(5 3)`: sin la comilla, `(5 3)` sería una combinación con 5 como operador, y el paso
  ya no valdría lo mismo que el anterior. Una lista citada es un valor (regla 1).
- **La primera llamada.** Los pasos del archivo, con su regla:

  ```scheme sin-ejecutar
  (cuadrados '(2 5 3))
  = (cond ((null? '(2 5 3)) '())
          (else (cons (* (car '(2 5 3)) (car '(2 5 3))) (cuadrados (cdr '(2 5 3))))))  ; regla 4
  = (cond (#f '())
          (else (cons (* (car '(2 5 3)) (car '(2 5 3))) (cuadrados (cdr '(2 5 3))))))  ; regla 3
  = (cons (* (car '(2 5 3)) (car '(2 5 3))) (cuadrados (cdr '(2 5 3))))  ; regla 5, dos veces
  = (cons (* 2 2) (cuadrados (cdr '(2 5 3))))                           ; regla 3, dos veces
  = (cons 4 (cuadrados (cdr '(2 5 3))))                                 ; regla 3
  = (cons 4 (cuadrados '(5 3)))                                         ; regla 3
  ```

  El `cond` tacha la primera cláusula y se queda con la del `else`; los dos `car` se aplican en un
  mismo renglón. Al final queda un `cons` pendiente, como quedaba una suma en el producto.
- **La traza entera,** de a una llamada por línea:

  ```scheme sin-ejecutar
  (cuadrados '(2 5 3))
  = (cons 4 (cuadrados '(5 3)))
  = (cons 4 (cons 25 (cuadrados '(3))))
  = (cons 4 (cons 25 (cons 9 (cuadrados '()))))
  = (cons 4 (cons 25 (cons 9 '())))
  = (cons 4 (cons 25 '(9)))
  = (cons 4 '(25 9))
  = '(4 25 9)
  ```

  La forma es la del producto: los `cons` pendientes crecen hasta que se llega a la lista vacía,
  uno por elemento, y después se resuelven de adentro hacia afuera. El primer `cons` que se aplica
  es el del **último** elemento, aunque la traza empezó por el primero.
- **La rama que no se calcula.** En la cuarta línea, `(cuadrados '())` elige la primera cláusula, y
  la del `else`, que pediría `(car '())`, no se evalúa nunca. Sin la regla de las formas especiales,
  la traza se trabaría ahí, con un error.

Para probar una variante: cambiar `(* (car l) (car l))` por `(+ (car l) 1)` y escribir la traza de
`'(2 5 3)` con la definición nueva; escribir la traza de `(cuadrados '())`, que tiene un solo paso
de cada regla.

## Recursión generativa: el mcd de Euclides

En las trazas anteriores, el argumento de la llamada recursiva es el **predecesor** del natural, o
el **resto** de la lista: una parte del dato, que la plantilla de la sección 2.5 ya escribe. Hay
funciones recursivas que se llaman con un dato **calculado**, que no es una parte del que
recibieron. Se llaman **generativas**, porque el problema siguiente se genera con una cuenta.

El ejemplo más antiguo es el máximo común divisor de Euclides. El mcd de `a` y `b` es el mayor
natural que divide a los dos. Si `r` es el resto de dividir `a` por `b`, entonces $a = qb + r$ para
algún cociente $q$, y todo número que divide a `a` y a `b` divide también a `r`, y al revés: `a` y
`b` tienen los mismos divisores comunes que `b` y `r`. Por eso el mcd de `a` y `b` es el de `b` y
`r`, y el de `a` y 0 es `a`, porque todo número divide a 0.

::: ejemplo 2-6-mcd el mcd de 252 y 105
<small>Fuentes: L99-P32, CS017-F07-HW4-6, COMP210-S03-Lab10, RFSE-ej-mcd, DP-ej-diagrama-de-proceso,
DP-Q3.2-3, DP-Q3.3-2.</small>
:::

- **La traza.** Una línea por llamada, después de evaluar el resto:

  ```scheme sin-ejecutar
  (mcd 252 105)
  = (mcd 105 (remainder 252 105))   ; reglas 4 y 5: b no es 0
  = (mcd 105 42)                    ; regla 3
  = (mcd 42 21)
  = (mcd 21 0)
  = 21                              ; regla 5: b es 0, y el if vale a
  ```

  252 es 2 · 105 + 42, 105 es 2 · 42 + 21, y 42 es 2 · 21 + 0: el último resto que no es 0, 21,
  es el mcd.
- **La expresión no crece.** No queda ninguna operación pendiente: el valor de la llamada
  recursiva es el valor de la función, sin sumarle ni combinarle nada. Cada línea es un problema
  completo, más chico que el anterior. Esa forma de traza, sin nada pendiente, es la de un
  **proceso iterativo**, y la sección 3.7 le pone nombre.
- **El orden de los argumentos.** `(mcd 105 252)` también da 21: el resto de 105 por 252 es 105, y
  la primera llamada los da vuelta, `(mcd 252 105)`. No hace falta preguntar cuál es el mayor.
- **Por qué termina.** La plantilla de la sección 2.5 garantizaba la terminación sola: el natural
  bajaba de a uno hasta 0. Aquí `b` no baja de a uno, así que hace falta un **argumento**: el
  segundo argumento de cada llamada es el resto de una división por el anterior, y el resto es
  siempre menor que el divisor y nunca negativo. Los segundos argumentos, 105, 42, 21 y 0, son
  naturales que bajan en cada llamada, y no hay una sucesión infinita de naturales que bajen
  siempre. La función hace, a lo sumo, `b + 1` llamadas, y en la práctica muchas menos: aquí,
  cuatro.
- **La primitiva.** R5RS ya trae el mcd, `gcd` (de *greatest common divisor*), y la última forma
  del archivo compara las dos en cuatro pares.

::: info gcd con 0
`(mcd 9 0)` vale 9, como dice la definición, y `(gcd 9 0)` también: el informe R5RS (6.2.5) define
`gcd` como el máximo común divisor, que nunca es negativo, así que `(gcd n 0)` es el valor absoluto
de `n`. Racket con R5RS y el intérprete de estas páginas dan lo mismo.
:::

Para probar una variante: escribir la traza de `(mcd 89 55)`, dos números seguidos de la sucesión
de Fibonacci, y contar las llamadas; probar `(mcd 0 0)` y decir si el valor tiene sentido.

::: plantilla La receta de la recursión generativa
Una función generativa no tiene una plantilla que salga de la forma del dato. *How to Design
Programs*, que distingue la recursión estructural de la generativa, propone en su lugar unas
preguntas; aquí son cinco:

1. ¿Cuándo el problema es **trivial**, y cuál es entonces la respuesta? Para el mcd, cuando `b` es
   0, y la respuesta es `a`.
2. ¿Cómo se **genera** un problema más fácil? Con `b` y el resto de `a` por `b`.
3. ¿Cómo se **combina** su solución para dar la del problema original? En el mcd, no hace falta
   combinar: es la misma.
4. ¿Por qué la solución del problema generado sirve para el original? Porque `a`, `b` y `b`, `r`
   tienen los mismos divisores comunes.
5. ¿Por qué **termina**? Qué natural baja en cada llamada: el segundo argumento.
:::

::: ejercicio 2-6-03 ¿Son coprimos?
★ **(1)** Dos naturales positivos son **coprimos** si su único divisor común es 1: 35 y 64 lo son,
35 y 63 no, porque 7 divide a los dos. Escribir `coprimos?` por composición con el `mcd` del
ejemplo, que el bloque ya trae.

<small>Fuente: L99-P33.</small>
:::

[Solución del ejercicio 2-6-03](./soluciones-2-6.md#ejercicio-2-6-03)

## La potencia rápida, y por qué termina

La potencia del ejercicio 1-8-09 multiplica la base `n` veces: para $3^{10}$, diez multiplicaciones.
Hay una manera más rápida, que usa una propiedad de las potencias: si `n` es par,
$b^n = (b^{n/2})^2$. Para $3^{10}$ alcanza con calcular $3^5$ y elevarlo al cuadrado.

::: ejemplo 2-6-potencia-rapida la potencia por cuadrados
<small>Fuente: CS2500-S23-Lab10-mp2.</small>
:::

- **Tres casos.** Con exponente 0, la potencia es 1. Con un exponente par, es el cuadrado de la
  potencia de la mitad, `(quotient n 2)`. Con uno impar, la base por la potencia de `n - 1`, que es
  par.
- **La traza.** Una línea por llamada a `potencia-rapida`:

  ```scheme sin-ejecutar
  (potencia-rapida 3 10)
  = (cuadrado (potencia-rapida 3 5))                                ; 10 es par
  = (cuadrado (* 3 (potencia-rapida 3 4)))                          ; 5 es impar
  = (cuadrado (* 3 (cuadrado (potencia-rapida 3 2))))
  = (cuadrado (* 3 (cuadrado (cuadrado (potencia-rapida 3 1)))))
  = (cuadrado (* 3 (cuadrado (cuadrado (* 3 (potencia-rapida 3 0))))))
  = (cuadrado (* 3 (cuadrado (cuadrado (* 3 1)))))                  ; el caso base
  = (cuadrado (* 3 (cuadrado (cuadrado 3))))
  = (cuadrado (* 3 (cuadrado 9)))
  = (cuadrado (* 3 81))
  = (cuadrado 243)
  = 59049
  ```

  Seis llamadas y cinco multiplicaciones, tres de ellas dentro de `cuadrado`. La potencia de 1-8-09
  hace once llamadas y diez multiplicaciones para el mismo número. Con exponentes grandes la
  diferencia crece: para $2^{1000}$, `potencia` hace 1001 llamadas y `potencia-rapida`, 16. Cada
  dos llamadas, a lo sumo, el exponente se reduce a la mitad.
- **Fuera de la plantilla.** La plantilla de un natural llama con `(- n 1)`. Aquí, en el caso par,
  la llamada es con `(quotient n 2)`, que no es el predecesor: es una recursión **generativa**, y
  la terminación no viene garantizada por la plantilla.
- **Por qué termina.** El exponente es un natural, y baja en cada llamada: si `n` es par y no es 0,
  la mitad es menor que `n`; si es impar, `n - 1` es menor que `n`. Y nunca se vuelve negativo: la
  mitad de un natural es un natural, y `n - 1` se calcula solo cuando `n` es impar, es decir, por
  lo menos 1. Los exponentes de la traza, 10, 5, 4, 2, 1 y 0, lo muestran. Como en el mcd, no hay
  una sucesión infinita de naturales que bajen siempre.
- **Con otras bases.** Como en la potencia de 2.5, la base puede ser cualquier número:
  `(potencia-rapida 1/2 5)` vale 1/32.

**Una función que no termina.** Las ecuaciones pueden ser todas verdaderas y la función no terminar.
Para un exponente impar, también es cierto que $b^n = b^{n+1} / b$, y $n + 1$ es par. Con esa
ecuación en lugar de la de `n - 1`:

```scheme sin-ejecutar
(define (potencia-que-no-termina base n)
  (cond ((zero? n) 1)
        ((even? n) (cuadrado (potencia-que-no-termina base (quotient n 2))))
        (else (/ (potencia-que-no-termina base (+ n 1)) base))))

(potencia-que-no-termina 3 1)   ; no termina
```

Con exponente 1, la llamada es con 2, que es par; la mitad de 2 es 1, y se vuelve al principio:
1, 2, 1, 2… para siempre. Cada paso usa una ecuación cierta, pero el exponente no baja. La
terminación no es un detalle que se arregla después: es parte del diseño, y se argumenta como se
argumentan los valores, con un natural que baja en cada llamada.

::: tip Una medida que baja
Una función recursiva termina si hay una **medida**, un natural calculado con los argumentos, que
baja en cada llamada recursiva. Con la plantilla de 2.5, la medida es el mismo argumento. En las
funciones generativas hay que encontrarla:

- en `mcd`, el segundo argumento;
- en `potencia-rapida`, el exponente;
- en `meses-hasta`, del ejercicio 2-5-14, el capital sube, así que la medida tiene que ser otra
  cosa: cuántas veces cabe el aumento de este mes, `(* capital tasa)`, en lo que falta para el
  objetivo, redondeado hacia arriba. Como el capital crece, el aumento también, y la medida baja
  por lo menos uno por mes;
- en Ackermann, del ejercicio 2-5-29, una medida que no es un natural sino un par, comparado
  como en un diccionario: tampoco hay una sucesión infinita de pares de naturales que bajen siempre
  en ese orden.

Hay funciones para las que nadie encontró la medida: el ejercicio 2-6-22, Collatz, es una.
:::

Para probar una variante: contar las llamadas de `(potencia-rapida 2 1024)` y de
`(potencia-rapida 2 1023)`, y explicar por qué la segunda hace más, con un exponente menor; cambiar en la versión
que no termina el exponente 1 por 0, y ver que con 0 sí termina.

## Dónde deja de servir el modelo

La regla 2 dice que un nombre se reemplaza por **su** valor, como si cada nombre tuviera uno solo.
En la Parte I es así: el valor de un nombre es el que le dio su `define`, o el argumento efectivo
que le tocó en una aplicación, y no cambia. Por eso la sustitución puede reemplazar un nombre por su
valor en cualquier momento y en cualquier lugar, y el resultado no depende de cuándo se hizo.

Con una asignación, eso se termina. El contador de la sección 2.3 tiene un nombre, `n`, que vale 0,
después 1, después 2. Si se sustituye `(contador)` por el valor de su cuerpo, como manda la regla 4,
las dos llamadas de `(+ (contador) (contador))` dan el mismo número, y la suma vale 2; el programa
da 3, porque entre una llamada y otra `n` cambió. La sustitución no tiene manera de decir «el valor
de `n` en este momento»: no tiene momentos. Pasa lo mismo con un procedimiento que asigna a su
propio argumento nominal: sustituir el argumento por su valor en el cuerpo deja una asignación a
un número, que no tiene sentido. El argumento nominal ya no es el nombre de un valor, sino el de un
**lugar** donde se guarda un valor que cambia.

Para los programas con asignación hace falta otro modelo, el de los **entornos**, que guarda en cada
lugar su valor de cada momento; es el de la Parte III, con *Structure and Interpretation of
Computer Programs*. Para todo lo demás, que es toda la Parte I, alcanza con la sustitución: es la
recompensa de programar sin asignación.

## Las reglas, en una tabla

| Regla | Qué se reescribe | Por qué cosa | Ejemplo |
|---|---|---|---|
| 1. Un valor | Un número, un booleano, una cadena, una lista citada | Nada: ya es un valor | `16`, `'(4 25 9)` |
| 2. Un nombre | Un nombre definido | Su valor | `lado` por `5` |
| 3. Una primitiva | Una combinación de una primitiva con valores | Su resultado | `(* 4 4)` por `16` |
| 4. Una `lambda` | Una combinación de una `lambda` | El cuerpo, con los nominales sustituidos por los efectivos | `(cuadrado 4)` por `(* 4 4)` |
| 5. Una forma especial | `if`, `cond`, `let`, `and`, `or` | Lo que dice su regla | `(if #t a b)` por `a` |

Ejercicios de esta sección: [Práctica 2.6](./practica-2-6.md).
