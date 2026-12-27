---
search: false
---

# Soluciones de la sección 2.2

Soluciones de los ejercicios de la sección «[2.2 El orden de evaluación no importa](./seccion-2-2.md)»
del [capítulo 2](./index.md): el ★ del texto y el de su [práctica](./practica-2-2.md). Los dos se
responden en tablas, y la solución muestra cada respuesta con su explicación.

## Ejercicio 2-2-01 — El otro orden {#ejercicio-2-2-01}

**Ejemplos primero.** Antes de reducir, conviene saber adónde se llega. De izquierda a derecha, la
expresión `(- (* p (+ q 2)) (* q r))`, con `p` igual a 5, `q` a 3 y `r` a 4, se reduce así:

```text
(- (* p (+ q 2)) (* q r))
⇒ (- (* 5 (+ q 2)) (* q r))
⇒ (- (* 5 (+ 3 2)) (* q r))
⇒ (- (* 5 5) (* q r))
⇒ (- 25 (* q r))
⇒ (- 25 (* 3 r))
⇒ (- 25 (* 3 4))
⇒ (- 25 12)
⇒ 13
```

Vale 13, y la reducción de derecha a izquierda tiene que llegar al mismo número. Si no llega, hay un
error en algún paso.

**Qué es «lo de más a la derecha».** En cada paso se busca, leyendo la expresión desde el final, lo
primero que se puede reducir: un nombre, o una aplicación de una primitiva cuyos operandos ya son
todos números. Un número suelto no se reduce: ya es un valor.

**Un primer intento que falla.** Un error frecuente es reemplazar de una vez todas las apariciones
de un nombre:

```scheme
(define p 5)
(define q 3)
(define r 4)
(- (* p (+ 3 2)) (* 3 r))
```

La expresión vale 13, así que **Comprobar** la aceptaría como paso 1. Pero son dos pasos en uno, y
además el `q` de la izquierda se reemplazó antes que `r`, que está más a la derecha. El valor no
cambió porque la expresión es pura: justamente por eso Verificar no puede ver el error.

**La traza completa.** Lo de más a la derecha es `r`. Después, `q` en `(* q r)`, y entonces
`(* 3 4)` ya se puede aplicar. La subexpresión derecha quedó en 12, y solo ahora se baja a la
izquierda, donde lo último es `(+ q 2)`: su 2 ya es un número, así que el siguiente paso reemplaza
`q`.

```text
(- (* p (+ q 2)) (* q r))
⇒ (- (* p (+ q 2)) (* q 4))
⇒ (- (* p (+ q 2)) (* 3 4))
⇒ (- (* p (+ q 2)) 12)
⇒ (- (* p (+ 3 2)) 12)
⇒ (- (* p 5) 12)
⇒ (- (* 5 5) 12)
⇒ (- 25 12)
⇒ 13
```

Las dos trazas tienen ocho pasos, pero pasan por expresiones distintas, y se juntan en `(- 25 12)`.

::: solucion 2-2-01
:::

**Ambigüedades.** El enunciado dice «de derecha a izquierda», y eso admite dos lecturas: reducir
siempre lo que está más a la derecha, como aquí, o terminar primero la subexpresión derecha entera y
dentro de ella ir de izquierda a derecha. Con la segunda lectura, los pasos 1 y 2 se invierten
(primero `q` y después `r` en `(* q r)`), y en la subexpresión izquierda `p` se reemplaza antes que
`q`. Las dos lecturas son órdenes válidos, y las dos llegan a 13; el enunciado fija la primera para
que haya una sola respuesta.

**Lo que Verificar no ve.** Cada fila compara el valor de la expresión escrita con el de la
expresión de partida, y todos los pasos de cualquier reducción valen 13. Por eso Verificar acepta
cualquier expresión que valga 13, incluso `13` en la primera fila. Lo que sí detecta es un paso mal
hecho que cambia el valor, como `(* 3 4)` reemplazado por 7. Que cada fila sea el paso que
corresponde, y uno solo, lo comprueba quien lo resuelve, contra la traza de arriba.

### Otras soluciones

**Las dos ramas a la vez.** Como en la sección, los pasos de las dos subexpresiones se pueden
intercalar, o hacer al mismo tiempo. Si en cada paso se reduce lo de más a la derecha de **cada**
rama, la rama izquierda avanza desde el principio, reemplazando el `q` de `(+ q 2)`, mientras la
derecha reemplaza `r`:

```text
(- (* p (+ q 2)) (* q r))
⇒ (- (* p (+ 3 2)) (* q 4))
⇒ (- (* p 5) (* 3 4))
⇒ (- (* 5 5) 12)
⇒ (- 25 12)
⇒ 13
```

Cinco pasos en lugar de ocho, porque los tres primeros hacen dos reducciones cada uno, una en cada
rama. Es la evaluación en paralelo de la sección: las dos ramas no se comunican, y cada una avanza a
su ritmo.

## Ejercicio 2-2-02 — Cuando el orden sí importa {#ejercicio-2-2-02}

**Ejemplos primero.** Antes de las expresiones, conviene anotar qué hace cada llamada, partiendo de
las variables en 0:

- `siguiente()` da 1 y deja `contador` en 1; otra llamada da 2 y lo deja en 2.
- `acumulado(5)` deja `total` en 5 y da 5; si después viene `acumulado(2)`, deja `total` en 7 y da
  7. En el otro orden, `acumulado(2)` da 2 y `acumulado(5)`, 7.

**El método.** Para cada fila se hace una tabla con una línea por operando, en el orden que pide
la fila: qué se evalúa, cuánto vale y cómo quedan las variables. Solo al final se aplica la
operación. Con
`siguiente() - siguiente()` y el operando derecho primero:

| Paso | Qué se evalúa | Valor | `contador` después |
|---|---|---|---|
| 1 | el operando derecho, `siguiente()` | 1 | 1 |
| 2 | el operando izquierdo, `siguiente()` | 2 | 2 |
| 3 | la resta, izquierdo menos derecho | 2 − 1 = 1 | 2 |

**Un error frecuente.** Tomar «el operando derecho primero» como si también invirtiera la resta, y
responder 1 − 2 = −1. El orden de evaluación decide qué llamada se hace primero, no qué operando va
a cada lado: el operando izquierdo de `-` sigue siendo el minuendo.

::: solucion 2-2-02
:::

**Lo que muestran las respuestas.** En las filas de la resta y de `10 * siguiente() + siguiente()`
cambiar el orden cambia el valor. En la suma `siguiente() + siguiente()` no: los dos órdenes dan 1
y 2, en distinto lugar, y la suma conmuta. Pero esa expresión vale 3, y `2 * siguiente()` vale 2: con
seudofunciones, $x + x = 2x$ deja de valer, que es lo que la sección 2.3 llama perder la
transparencia referencial.

**Las filas de `acumulado`** muestran la otra cara: aunque una sola llamada no se repita, la
seudofunción cambia una variable, `total`, que el otro operando lee. En `total + acumulado(4)`, el
valor de `total` depende de si se lee antes o después de la llamada: 0 o 4. Es el caso de
`llamadas + 2 * cuadrado(3)` de la sección.

**Ambigüedades.** El enunciado dice que cada fila empieza con las variables en 0. Si las filas se
evaluaran una detrás de otra, sin volver a 0, cada respuesta dependería además de todas las filas
anteriores: otra manera de ver que, con seudofunciones, para conocer el valor de una expresión hay
que conocer la historia entera del programa.

### Otras soluciones

**La versión pura.** Como en el ejemplo de la bandera, `siguiente` se puede escribir en Scheme
recibiendo el contador y devolviendo un par con el valor y el contador nuevo. Entonces cada llamada
dice de qué contador parte, y la resta de dos llamadas sucesivas se escribe con un `let*`, que
muestra cuál va primero:

```scheme
(define (siguiente contador)
  (let ((nuevo (+ contador 1)))
    (cons nuevo nuevo)))

(let* ((primera (siguiente 0))
       (segunda (siguiente (cdr primera))))
  (list (- (car primera) (car segunda))
        (- (car segunda) (car primera))))
```

Vale `(-1 1)`: los dos valores de la tabla, cada uno escrito como un programa distinto. Ya no hay
una expresión que valga −1 o 1 según el intérprete que la evalúe, sino dos expresiones, cada una con su
valor.
