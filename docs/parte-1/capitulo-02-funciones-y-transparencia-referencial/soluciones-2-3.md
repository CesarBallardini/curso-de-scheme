---
search: false
---

# Soluciones de la sección 2.3

Soluciones de los ejercicios de la sección «[2.3 Transparencia referencial](./seccion-2-3.md)» del
[capítulo 2](./index.md): los dos ★ del texto y el desafío de su [práctica](./practica-2-3.md).

## Ejercicio 2-3-01 — El polinomio de Horner {#ejercicio-2-3-01}

**Ejemplos primero.** Antes de escribir código, conviene saber qué tiene que dar. Con la suma de
potencias, $p(2) = 2 \cdot 8 - 3 \cdot 4 + 5 \cdot 2 - 7 = 16 - 12 + 10 - 7 = 7$, $p(0) = -7$, que es
el término independiente, y $p(1) = 2 - 3 + 5 - 7 = -3$, que es la suma de los coeficientes.

**De dónde sale la forma de Horner.** Se saca $x$ de factor común en todos los términos menos el
último, y se repite lo mismo adentro:

$$
2x^3 - 3x^2 + 5x - 7 = (2x^2 - 3x + 5)\,x - 7 = ((2x - 3)\,x + 5)\,x - 7
$$

Cada paso usa la propiedad distributiva, así que las tres expresiones valen lo mismo para cualquier
$x$. La de la derecha se calcula de adentro hacia afuera: se empieza con el primer coeficiente, 2,
y en cada paso se multiplica lo que se lleva por $x$ y se suma el coeficiente siguiente.

**El código crece de adentro hacia afuera.** Cada paréntesis de la fórmula es una combinación de
Scheme:

```text
(* 2 x)                                 2x
(- (* 2 x) 3)                           2x - 3
(* (- (* 2 x) 3) x)                     (2x - 3)x
(+ (* (- (* 2 x) 3) x) 5)               (2x - 3)x + 5
(* (+ (* (- (* 2 x) 3) x) 5) x)         ((2x - 3)x + 5)x
(- (* (+ (* (- (* 2 x) 3) x) 5) x) 7)   ((2x - 3)x + 5)x - 7
```

**Una versión que falla.** Con tantos paréntesis, es fácil perder una multiplicación. Esta versión
olvida el último producto por `x`:

```scheme
(define (polinomio x)
  (+ (* 2 (expt x 3)) (* -3 (expt x 2)) (* 5 x) -7))

(define (polinomio-horner x)
  (- (+ (* (- (* 2 x) 3) x) 5) 7))

(list (polinomio 1) (polinomio-horner 1)
      (polinomio 2) (polinomio-horner 2)
      (polinomio 0) (polinomio-horner 0))
```

La lista vale `(-3 -3 7 0 -7 -2)`. En 1 las dos funciones coinciden, y no por casualidad:
multiplicar por 1 no cambia nada, así que en $x = 1$ una multiplicación por $x$ olvidada no se
nota. En 2 y en 0 la diferencia aparece. Por eso las pruebas usan varios valores, y nunca solo el 1.

::: solucion 2-3-01
:::

**Por qué se pueden intercambiar.** Para todo número $x$, `(polinomio x)` y `(polinomio-horner x)`
valen lo mismo: lo asegura el álgebra de arriba, no las pruebas. Entonces, en cualquier programa que
use `polinomio`, se puede escribir `polinomio-horner` en su lugar sin cambiar ningún resultado, y al
revés. La forma de Horner hace tres productos y tres sumas; la suma de potencias, seis productos
(dos para $x^3$, uno para $x^2$ y tres por los coeficientes) y tres sumas. Reemplazar una por la
otra es una optimización que no puede romper nada, justamente porque las dos son expresiones sin
efectos.

**Con números inexactos, cuidado.** La igualdad del álgebra es la de los números exactos, que en
Scheme son los enteros y los racionales. Con números inexactos, cada forma redondea en lugares
distintos:

```scheme
(define (polinomio x)
  (+ (* 2 (expt x 3)) (* -3 (expt x 2)) (* 5 x) -7))

(define (polinomio-horner x)
  (- (* (+ (* (- (* 2 x) 3) x) 5) x) 7))

(list (polinomio 1.1) (polinomio-horner 1.1))
```

En Hoot vale `(-2.468 -2.467999999999999)`, y DrRacket da lo mismo. Las dos funciones son
intercambiables con números exactos; con inexactos, solo aproximadamente. Por eso las pruebas usan
enteros y racionales, como `1/2` y `-2/3`, que Scheme calcula sin redondear.

**Lo que Verificar no ve.** Verificar compara valores, así que no ve cómo se calcularon.
`(define (polinomio-horner x) (polinomio x))` pasa todas las pruebas, y también una versión que use
`expt`: que el código tenga la forma de Horner lo comprueba quien lo escribe. Tampoco las pruebas
demuestran que las dos funciones son iguales para todo $x$: comprueban ocho puntos. Si el código es
un polinomio de grado 3 o menos, alcanzaría con cuatro, porque dos polinomios así que coinciden en
cuatro puntos son el mismo; pero Verificar no sabe qué clase de función escribió el estudiante. El
ejercicio 2-7-13 vuelve sobre la diferencia entre probar en muchos puntos y demostrar con álgebra.

**Ambigüedades.** «Sin `expt`» no prohíbe escribir $x^3$ como `(* x x x)`. Esa versión da los mismos
valores, pero no es la de Horner: sigue calculando cada potencia por separado.

### Otras soluciones

**Un paso con nombre.** Cada paso de Horner hace lo mismo: multiplica lo acumulado por $x$ y suma un
coeficiente. Con ese paso como función, `paso`, el polinomio son tres pasos anidados, uno por
coeficiente después del primero:

::: solucion 2-3-01 con-paso Un paso con nombre
:::

`(paso 2 -3 x)` es $2x - 3$, el paso siguiente lo multiplica por $x$ y suma 5, y el último multiplica
otra vez y suma $-7$. Es la expresión de la solución, con la regla de reemplazar un nombre por su
definición usada al revés: donde se repetía `(+ (* … x) c)`, ahora dice `paso`. Cuando los
coeficientes sean una lista, el mismo paso se aplica a cada uno, y la forma de Horner sirve para un
polinomio de cualquier grado.

## Ejercicio 2-3-02 — ¿Intercambiables? {#ejercicio-2-3-02}

**El método.** Dos expresiones son intercambiables si valen lo mismo en cualquier contexto. Para
cada fila hay dos preguntas que buscan una razón para el «no»:

1. **¿Alguna lee algo que cambia?** Una variable que se asigna, como `tasa`, o un estado escondido,
   como el `n` de `contador`. Si la hay, la misma expresión puede valer distinto en distintos
   momentos, y el «sí» ya no está asegurado.
2. **¿Alguna no tiene valor?** Si una da un error o no termina y la otra vale algo, no se pueden
   intercambiar: en un programa, una lo detiene y la otra no.

Si las dos respuestas son «no», las dos expresiones son puras y valen lo mismo, y se responde «sí».

**Un error frecuente.** Responder con el álgebra sin mirar el programa: $0 \cdot x = 0$ para todo
número $x$, pero `(/ 1 0)` no es un número. Scheme calcula los operandos de `*` antes de multiplicar,
así que `(* 0 (/ 1 0))` se detiene con el error de división por cero, y nunca llega a multiplicar.

::: solucion 2-3-02
:::

**Dos clases de «no».** Los «no» de la tabla tienen dos causas distintas. Los de `con_iva` y
`contador` vienen del estado: la expresión lee algo que cambia, y vale distinto en distintos
momentos. Los de `(* 0 (/ 1 0))` y `(car (cons 1 (/ 1 0)))` vienen del orden de evaluación: el
álgebra diría que valen 0 y 1, pero Scheme calcula todos los operandos antes de aplicar, y uno de
ellos no tiene valor. Es el límite que señaló la sección 2.2: un orden puede llegar a un valor y otro
no. En Haskell, que calcula cada operando solo cuando hace falta, `head [1, div 1 0]` vale 1, porque
`head` no pide nunca el segundo elemento. Las listas de la sección 6.3 hacen lo mismo en Scheme, con
`delay`.

**El `if`.** `(if #t 1 (/ 1 0))` y `1` son intercambiables porque `if` es una forma especial
(sección 1.6): evalúa la condición y después solo la rama que elige. La división por cero está
escrita, pero nunca se calcula.

**Ambigüedades.** La fila de `mas-tres` y `otro-mas-tres` dice «en una expresión que los aplica».
Sin esa condición, la respuesta sería otra: `(eq? mas-tres mas-tres)` vale `#t` y
`(eq? mas-tres otro-mas-tres)` vale `#f` en Hoot, así que hay un programa que los distingue. Ese
programa pregunta por la identidad, no por el valor, y su resultado depende del intérprete, porque
R5RS no lo fija. La fila de `(+ (f 2) (f 2))` vale para cualquier `f` sin `set!`, también una que da
un error o no termina con 2: entonces las dos expresiones dan el mismo error, o ninguna termina.

**Lo que Verificar no ve.** La tabla corrige cada respuesta, pero no la razón. Responder «sí» en
`(+ (f 2) (f 2))` porque «la suma de dos cosas iguales es el doble» es correcto aquí, y la misma
razón da la respuesta equivocada en la fila del contador.

### Otras soluciones

**Preguntarle al intérprete.** Las filas que son Scheme sin `set!` se pueden ejecutar. Las que
dicen «sí» dan, de a pares, el mismo valor:

```scheme
(define a 3)
(define b 4)
(define (cuadrado x)
  (* x x))

(list (let ((s (+ a b))) (* s s))
      (* (+ a b) (+ a b))
      (cuadrado (+ 4 5))
      (* (+ 4 5) (+ 4 5))
      (if #t 1 (/ 1 0))
      1)
```

La lista vale `(49 49 81 81 1 1)`. En cambio, `(* 0 (/ 1 0))`, ejecutada sola, da el error de
división por cero en lugar de 0. Ejecutar sirve para encontrar un «no», pero no para asegurar un
«sí»: un par de expresiones que coinciden con estos valores de `a` y `b` puede no coincidir con
otros.

## Ejercicio 2-3-03 — Una función misteriosa {#ejercicio-2-3-03}

**Ejemplos primero.** Para entender una función que no se conoce, se la sigue a mano en llamadas
chicas, cláusula por cláusula. El `cond` de `misterio` tiene cuatro casos:

1. la lista vacía vale 1;
2. si el primer elemento no es un par (es un símbolo, un número o `'()`), se lo saltea y se sigue con
   el resto;
3. si el primer elemento es un par, se comparan dos números: lo que vale el resto, y uno más que lo
   que vale el primer elemento. Si el resto es mayor, vale el resto;
4. si no, vale uno más que el primer elemento.

Con `'((sol) luna mar)`, el primer elemento, `(sol)`, es un par. El resto, `(luna mar)`, no tiene
pares, así que la cláusula 2 lo recorre hasta `'()` y vale 1. `(misterio '(sol))` vale 1 por la
misma razón, y uno más es 2. Como 1 no es mayor que 2, gana la cláusula 4:

```text
(misterio '((sol) luna mar))
  resto:   (misterio '(luna mar)) ⇒ (misterio '(mar)) ⇒ (misterio '()) ⇒ 1
  primero: (+ 1 (misterio '(sol))) ⇒ (+ 1 1) ⇒ 2
  (> 1 2) es falso: vale 2
```

**Parte A.** Con la lista plana `'(sol luna mar)`, la cláusula 2 se aplica tres veces y la 1 da el
valor: 1. Con `'(sol (luna ((mar))))`, cada vez que se entra a un par se suma 1: la lista de afuera
es el nivel 1, `(luna ((mar)))` el 2, `((mar))` el 3 y `(mar)` el 4. Vale 4.

**Parte B.** El número es la **profundidad** de la lista: cuántos niveles de paréntesis hay, uno
dentro de otro, contando el de afuera. Una lista plana tiene profundidad 1, y cada elemento que es
una lista agrega un nivel. La cláusula 3 elige el mayor de dos caminos: bajar al primer elemento
(un nivel más) o seguir por el resto (el mismo nivel).

**Parte C, la recursión repetida.** Si la condición de la cláusula 3 es verdadera, `(misterio (cdr l))`
se calcula dos veces: en la condición y en el resultado. Si es falsa, `(+ 1 (misterio (car l)))` se
calcula dos veces: en la condición y en la cláusula 4. Como `misterio` es pura, cada una de esas
llamadas vale lo mismo las dos veces, y se puede calcular una vez y nombrarla: es reemplazar iguales
por iguales, como el `let` de la sección.

**Un primer intento que falla.** Lo más directo es poner el `let` al principio del cuerpo, para que
los dos nombres estén disponibles en todo el `cond`:

```scheme
(define (misterio l)
  (let ((resto (misterio (cdr l)))
        (primero (+ 1 (misterio (car l)))))
    (cond ((null? l) 1)
          ((not (pair? (car l))) resto)
          ((> resto primero) resto)
          (else primero))))

(misterio '(sol))
```

Da un error: `cdr: argumento de tipo incorrecto (se esperaba pair): ()`. El `let` calcula sus dos
valores antes de que el `cond` pregunte nada, también cuando `l` es `'()`, y entonces pide el `cdr`
de la lista vacía. Lo mismo pasaría con `(misterio (car l))` cuando el primer elemento es un
símbolo: `(cdr 'sol)` tampoco existe. Antes, cada llamada estaba protegida por la cláusula que la
contenía; el `let` la sacó de esa protección.

**El `let`, en su lugar.** Los dos valores solo hacen falta cuando el primer elemento es un par, así
que el `let` va dentro de esa rama, que pasa a ser el `else`:

```scheme
(define (misterio l)
  (cond ((null? l) 1)
        ((not (pair? (car l))) (misterio (cdr l)))
        (else (let ((resto (misterio (cdr l)))
                    (primero (+ 1 (misterio (car l)))))
                (if (> resto primero) resto primero)))))

(list (misterio '(sol luna mar))
      (misterio '((sol) luna mar))
      (misterio '(sol (luna ((mar))))))
```

La lista vale `(1 2 4)`, los mismos valores de la Parte A. Las cláusulas 3 y 4 quedaron en un solo
`if`, que elige el mayor de los dos números.

**El auxiliar.** `(if (> resto primero) resto primero)` no tiene nada de listas: es el mayor de dos
números, y merece un nombre. Con `mayor`, la solución queda así:

::: solucion 2-3-03
:::

**Por qué el `let` ahorra.** `let` liga cada nombre al **valor** de su expresión, que se calcula una
vez, antes del cuerpo: es el orden aplicativo de la sección 2.2. Si `let` reemplazara cada nombre
del cuerpo por la expresión sin calcular, como el orden normal, el cuerpo volvería a tener
`(misterio (cdr l))` escrito dos veces, y lo calcularía dos veces: no ahorraría nada. El ahorro
también se puede ver en el grafo de la sección: con el `let`, cada llamada es un nodo compartido.

**Cuánto se ahorra.** En la versión original, cuando el resto es más profundo que el primer
elemento, la llamada sobre el resto se hace dos veces, y cada una repite lo mismo un nivel más
abajo. Con una lista de elementos cada vez más profundos, como `'((sol) ((luna)) (((mar))))`, la
cantidad de llamadas se duplica con cada elemento: con veinte elementos así, la llamada sobre el
último resto se repite cientos de miles de veces. La versión con `let` hace cada llamada una vez. La
sección 3.10 enseña a contar esos pasos.

**Ambigüedades.** Con `pair?`, una lista vacía dentro de otra cuenta como un átomo:
`(misterio '(() luna))` vale 1. Se podría sostener que `()` es un nivel de paréntesis, y que la
lista tiene profundidad 2; algunos libros, como *The Little Schemer*, no consideran átomo a la
lista vacía, y con su definición la respuesta sería 2. Las pruebas siguen la definición del
enunciado. Cuando `resto` y `primero` son iguales, `mayor` devuelve cualquiera de los dos, que valen
lo mismo.

**Lo que Verificar no ve.** Las pruebas comparan valores, y la función original da los mismos
valores que la nueva: el código del enunciado, sin cambiar nada, pasa todas las pruebas. Que cada
llamada se haga una sola vez, y que haya un `let` y un `mayor`, lo comprueba quien lo resuelve,
contra la solución. En la Parte B, Verificar acepta solo `'profundidad`; `'anidamiento` o
`'nivel-de-anidamiento` describen lo mismo y son respuestas correctas, aunque la tabla las marque
como distintas.

### Otras soluciones

**Con `max`.** R5RS ya tiene el mayor de varios números, `max`. Y no hace falta el `let`: los
argumentos de una aplicación se calculan una vez cada uno antes de aplicar, y dentro de la función
quedan ligados a sus parámetros, como los nombres de un `let`. Un `let` es, de hecho, la aplicación
de un `lambda` (sección 1.7).

::: solucion 2-3-03 con-max Con max
:::
