; fuentes: PY-sp18-hw09.how-many-dots, PY-sp18-hw08.nodots
;;; propuesto
; Un árbol de pares es un átomo o un par cuyo car y cuyo cdr son árboles
; de pares. Un par con punto es un par cuyo cdr no es un par ni la lista
; vacía: al escribirlo, el intérprete pone un punto antes de ese cdr.

; con-punto?: si el cdr del par p no es un par ni la lista vacía.
; firma: (par-de arbol-de-pares arbol-de-pares) -> booleano
(define (con-punto? p)
  (not (or (pair? (cdr p)) (null? (cdr p)))))

; A. cantidad-de-puntos: cuántos pares con punto hay en s, a cualquier
; profundidad.
; (cantidad-de-puntos '((1 . 2) 3 . 4)) ; ⇒ 2
; firma: arbol-de-pares -> natural
(define (cantidad-de-puntos s)
  ...)

; B. sin-puntos: s convertido en una lista propia, a cualquier
; profundidad: cada cdr que no es un par ni la lista vacía pasa a ser una
; lista de un elemento, con él adentro.
; (sin-puntos '((1 . 2) 3 . 4)) ; ⇒ ((1 2) 3 4)
; firma: arbol-de-pares -> arbol-de-pares
(define (sin-puntos s)
  ...)
;;; solucion
; firma: (par-de arbol-de-pares arbol-de-pares) -> booleano
(define (con-punto? p)
  (not (or (pair? (cdr p)) (null? (cdr p)))))

; A. Dos preguntas, como copia: un átomo no tiene pares; un par suma 1 si
; tiene punto, más los puntos de su car y de su cdr.
; firma: arbol-de-pares -> natural
(define (cantidad-de-puntos s)
  (if (pair? s)
      (+ (if (con-punto? s) 1 0)
         (cantidad-de-puntos (car s))
         (cantidad-de-puntos (cdr s)))
      0))

; B. copia, con un cambio en el cdr: si es un átomo que no es la lista
; vacía, va en una lista de uno.
; firma: arbol-de-pares -> arbol-de-pares
(define (sin-puntos s)
  (if (pair? s)
      (cons (sin-puntos (car s))
            (cola-sin-puntos (cdr s)))
      s))

; cola-sin-puntos: el cdr de un par, convertido en una lista propia.
; firma: arbol-de-pares -> arbol-de-pares
(define (cola-sin-puntos c)
  (if (or (pair? c) (null? c))
      (sin-puntos c)
      (list c)))
;;; alternativa como-la-fuente
; firma: (par-de arbol-de-pares arbol-de-pares) -> booleano
(define (con-punto? p)
  (not (or (pair? (cdr p)) (null? (cdr p)))))

; Cuatro preguntas sobre s, que es una lista o la cola de una: la lista
; vacía, una cola que es un átomo (un punto), un par con un par en el car,
; y un par con un átomo en el car. Un átomo solo se encuentra como cola,
; porque un car que es un átomo no se recorre.
; firma: arbol-de-pares -> natural
(define (cantidad-de-puntos s)
  (cond ((null? s) 0)
        ((not (pair? s)) 1)
        ((pair? (car s))
         (+ (cantidad-de-puntos (car s)) (cantidad-de-puntos (cdr s))))
        (else (cantidad-de-puntos (cdr s)))))

; firma: arbol-de-pares -> arbol-de-pares
(define (sin-puntos s)
  (cond ((null? s) '())
        ((not (pair? s)) (list s))
        ((pair? (car s))
         (cons (sin-puntos (car s)) (sin-puntos (cdr s))))
        (else (cons (car s) (sin-puntos (cdr s))))))
;;; pruebas
(probar "A: una lista propia" (cantidad-de-puntos '(1 2 3)) 0)
(probar "A: un punto al final" (cantidad-de-puntos '(1 2 . 3)) 1)
(probar "A: dos puntos" (cantidad-de-puntos '((1 . 2) 3 . 4)) 2)
(probar "A: seis puntos anidados"
        (cantidad-de-puntos '((((((1 . 2) . 3) . 4) . 5) . 6) . 7))
        6)
(probar "A: escrita con puntos, pero es una lista"
        (cantidad-de-puntos '(1 . (2 . (3 . (4 . ())))))
        0)
(probar "A: la lista vacía" (cantidad-de-puntos '()) 0)
(probar "A: símbolos" (cantidad-de-puntos '((a . b) (c (d . e)) f)) 2)
(probar "B: un par" (sin-puntos '(1 . 2)) '(1 2))
(probar "B: un punto al final" (sin-puntos '(1 2 . 3)) '(1 2 3))
(probar "B: un par adentro" (sin-puntos '((1 . 2) 3)) '((1 2) 3))
(probar "B: adentro y al final" (sin-puntos '(1 (2 3 . 4) . 3)) '(1 (2 3 4) 3))
(probar "B: la misma, escrita de otra forma"
        (sin-puntos '(1 . ((2 3 . 4) . 3)))
        '(1 (2 3 4) 3))
(probar "B: una lista propia queda igual"
        (sin-puntos '((a b) c (d (e f))))
        '((a b) c (d (e f))))
(probar "B: la lista vacía" (sin-puntos '()) '())
(probar "B: pares en el car" (sin-puntos '(((x . y) . z))) '(((x y) z)))
(probar "sin-puntos no deja ningún punto"
        (cantidad-de-puntos (sin-puntos '((a . b) (c (d . e)) f . g)))
        0)
;;; predecir
; Cómo escribe el intérprete cada dato.
'(1 . (2 . (3 . ())))                  ; ⇒ (1 2 3)
; Tres pares, y el último cdr es la lista vacía: es una lista propia, y se escribe sin puntos. Los puntos de la forma escrita no son pares con punto.
(cons 1 (cons 2 3))                    ; ⇒ (1 2 . 3)
; El último cdr es 3, que no es un par ni la lista vacía: un par con punto. El intérprete escribe los elementos y pone el punto solo antes del 3.
'((1 . 2) . (3 . 4))                   ; ⇒ ((1 . 2) 3 . 4)
; El cdr del par de afuera es otro par, así que no lleva punto: se escribe como si fuera el resto de una lista. Hay dos pares con punto, (1 . 2) y (3 . 4).
(cons (cons 'a 'b) 'c)                 ; ⇒ ((a . b) . c)
; El par de afuera tiene c en el cdr: lleva punto. Su car, (a . b), también.
