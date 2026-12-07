; fuentes: ML-6.36
;;; contexto
; Las dos secciones del ejemplo 5-3-secciones.
; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (a b -> c) b -> (a -> c)
(define (seccion-derecha op y)
  (lambda (x) (op x y)))

; doblador, del ejemplo 5-3-fabricas: la función que le pasa a f el
; mismo valor dos veces.
; firma: (a a -> b) -> (a -> b)
(define (doblador f)
  (lambda (x) (f x x)))

; Los datos y las funciones del ejercicio 5-2-05.
(define medidas '(3 -1/2 0 7/4 -2))
(define angulos '(0 30 90 180 270))
(define cosas '(a 5 "sol"))
(define conjuntos '((a b c) (b d) (a) ()))
(define matriz '((1 2 4) (-5 1/3 10)))
(define pantalla '((#\h #\o #\space #\l #\a) (#\space #\space #\x)))
(define tablas '(((mate . 900) (yerba . 3200) (pan . 1500))
                 ((pan . 1600) (mate . 950))
                 ((yerba . 3300))))
(define palabras '((sol luna mar) (uno dos) (rojo verde azul gris)))

; sin-primero, de la sección 3.2: l sin la primera aparición de x.
; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; valor-de, de la sección 3.9: el valor de clave en la tabla, o
; por-omision si la clave no está.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))
;;; escribir
; Los pedidos del ejercicio 5-2-05, con map y una sección en lugar de la
; lambda: sin escribir ninguna lambda.
; ? A. Cada número de medidas, más 1/2.
(map (seccion-derecha + 1/2) medidas)
; La lambda era (lambda (x) (+ x 1/2)): el 1/2 está a la derecha de x. Como + es conmutativa, (seccion-izquierda + 1/2) da lo mismo.
; ? B. Cada ángulo de angulos, de grados a múltiplos de π: 90 da 1/2.
(map (seccion-derecha / 180) angulos)
; (lambda (g) (/ g 180)): el 180 está a la derecha del ángulo.
; ? C. Cada elemento de cosas en un par con él mismo, con doblador.
(map (doblador cons) cosas)
; (cons x x) usa x dos veces, y una sección deja libre un solo lugar. doblador, que no es una sección, pone el mismo valor en los dos.
; ? D. Para cada número de medidas, si es no negativo.
(map (seccion-derecha >= 0) medidas)
; (lambda (x) (>= x 0)). Del otro lado haría falta el otro operador: (seccion-izquierda <= 0).
; ? E. Cada elemento de cosas como un conjunto unitario.
(map (seccion-derecha cons '()) cosas)
; (cons x '()) es (list x). Sin ninguna sección también sirve (map list cosas).
; ? F. Cada conjunto de conjuntos, sin el elemento a, con sin-primero.
(map (seccion-izquierda sin-primero 'a) conjuntos)
; (lambda (c) (sin-primero 'a c)): lo fijo, 'a, es el primer argumento.
; ? G. El recíproco de cada número de matriz, en una matriz de la misma
;   forma. Pista: map también es una función de dos argumentos.
(map (seccion-izquierda map (seccion-izquierda / 1)) matriz)
; La lambda de afuera era (lambda (fila) (map (lambda (x) (/ 1 x)) fila)): map con su primer argumento fijo. Ese primer argumento, (lambda (x) (/ 1 x)), es a su vez la sección (seccion-izquierda / 1).
; ? H. La matriz de booleanos de pantalla: #t donde hay un espacio.
(map (seccion-izquierda map (seccion-derecha char=? #\space)) pantalla)
; La misma forma que G. char=? es simétrica, así que (seccion-izquierda char=? #\space) también sirve.
; ? El segundo elemento de cada lista de palabras, con list-ref.
(map (seccion-derecha list-ref 1) palabras)
; (lambda (s) (list-ref s 1)): la posición está a la derecha de la lista.
;;; clasificar
; ¿Se puede escribir cada lambda como una sección de una función de dos
; argumentos? Si no, ¿por qué?
; opciones: sección izquierda, sección derecha, no: la variable aparece dos veces, no: la variable está dentro de otra llamada, no: fija dos argumentos
(lambda (x) (+ x 1/2))                         ; ⇒ sección derecha
; Es (seccion-derecha + 1/2). Como + es conmutativa, la izquierda da los mismos valores, pero la lambda, tal como está escrita, fija el segundo argumento.
(lambda (g) (/ g 180))                         ; ⇒ sección derecha
; El 180 es un argumento como cualquier otro: (seccion-derecha / 180).
(lambda (x) (cons x x))                        ; ⇒ no: la variable aparece dos veces
; Una sección fija uno de los dos argumentos y deja el otro libre: no puede poner la misma x en los dos. Para eso está doblador.
(lambda (c) (sin-primero 'a c))                ; ⇒ sección izquierda
; (seccion-izquierda sin-primero 'a).
(lambda (t) (valor-de 'mate t 'no-hay))        ; ⇒ no: fija dos argumentos
; valor-de recibe tres argumentos, y la lambda fija el primero y el tercero. Las secciones son de funciones de dos.
(lambda (fila) (map (lambda (x) (/ 1 x)) fila)) ; ⇒ sección izquierda
; map es la función de dos argumentos, y lo fijo es su primer argumento, una función: (seccion-izquierda map (seccion-izquierda / 1)).
(lambda (x) (* 2 (+ x 1)))                     ; ⇒ no: la variable está dentro de otra llamada
; x no es un argumento de *: es un argumento de +, y (+ x 1) es el argumento de *. Hacen falta dos secciones, una después de la otra: es una composición, de la sección 5.5.
(lambda (s) (list-ref s 1))                    ; ⇒ sección derecha
; (seccion-derecha list-ref 1).
(lambda (x) (- 10 x))                          ; ⇒ sección izquierda
; (seccion-izquierda - 10): el 10 va primero.
(lambda (l) (append l l))                      ; ⇒ no: la variable aparece dos veces
; Como (cons x x): sí con (doblador append).
(lambda (p) (+ (car p) 1))                     ; ⇒ no: la variable está dentro de otra llamada
; El argumento de + es (car p), no p.
