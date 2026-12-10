; fuentes: 61A-MT3-2.P7
;;; propuesto
; Selectores que aceptan un flujo o una lista común. R5RS no tiene un
; predicado para reconocer una promesa: el cdr de un flujo es una
; promesa, y el de una lista no vacía es un par o la lista vacía.
; A. cabeza-de-flujo-o-lista y cola-de-flujo-o-lista: el primero y el
;    resto de s, que puede ser un flujo o una lista no vacía. La cola de
;    una lista es su cdr; la de un flujo, su cdr forzado.
;    (cola-de-flujo-o-lista '(1 2 3))                ; ⇒ (2 3)
;    (cabeza (cola-de-flujo-o-lista (naturales-desde 1)))  ; ⇒ 2
; B. primeros-de-flujo-o-lista: los primeros n elementos de s, en una
;    lista. s puede ser un flujo, una lista con al menos n elementos, o
;    una mezcla: una lista cuyo resto es un flujo, o al revés.
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

; Del ejemplo 6-3-flujos.
(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

; A.
; firma: ((flujo-de a) o (lista-no-vacia-de a)) -> a
(define (cabeza-de-flujo-o-lista s)
  ...)

; firma: ((flujo-de a) o (lista-no-vacia-de a)) -> ((flujo-de a) o (lista-de a))
(define (cola-de-flujo-o-lista s)
  ...)

; B.
; firma: natural ((flujo-de a) o (lista-de a)) -> (lista-de a)
(define (primeros-de-flujo-o-lista n s)
  ...)
;;; solucion
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

; A. El primero está en el car, en los dos casos.
; firma: ((flujo-de a) o (lista-no-vacia-de a)) -> a
(define (cabeza-de-flujo-o-lista s)
  (car s))

; Si el cdr es un par o la lista vacía, s es una lista, y el resto es
; el cdr. Si no, es la promesa de un flujo, y se fuerza.
; firma: ((flujo-de a) o (lista-no-vacia-de a)) -> ((flujo-de a) o (lista-de a))
(define (cola-de-flujo-o-lista s)
  (if (or (pair? (cdr s)) (null? (cdr s)))
      (cdr s)
      (force (cdr s))))

; B. primeros, con los selectores nuevos: en cada paso se decide otra
; vez si lo que queda es una lista o un flujo.
; firma: natural ((flujo-de a) o (lista-de a)) -> (lista-de a)
(define (primeros-de-flujo-o-lista n s)
  (if (= n 0)
      '()
      (cons (cabeza-de-flujo-o-lista s)
            (primeros-de-flujo-o-lista (- n 1) (cola-de-flujo-o-lista s)))))
;;; alternativa con-predicado
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

; La pregunta, con nombre: el cdr de una lista no vacía es una lista.
(define (con-resto-de-lista? s)
  (or (pair? (cdr s)) (null? (cdr s))))

(define (cabeza-de-flujo-o-lista s)
  (car s))

(define (cola-de-flujo-o-lista s)
  (if (con-resto-de-lista? s)
      (cdr s)
      (force (cdr s))))

; Con un acumulador y reverse, como en la sección 3.7.
(define (primeros-de-flujo-o-lista n s)
  (let recorrido ((n n) (s s) (hechos '()))
    (if (= n 0)
        (reverse hechos)
        (recorrido (- n 1)
                   (cola-de-flujo-o-lista s)
                   (cons (cabeza-de-flujo-o-lista s) hechos)))))
;;; pruebas
(define flujo-de-prueba
  (let desde ((n 1))
    (cons n (delay (desde (* 2 n))))))

(probar "A: la cabeza de una lista"
        (cabeza-de-flujo-o-lista '(sol luna))
        'sol)
(probar "A: la cabeza de un flujo"
        (cabeza-de-flujo-o-lista flujo-de-prueba)
        1)
(probar "A: la cola de una lista"
        (cola-de-flujo-o-lista '(1 2 3))
        '(2 3))
(probar "A: la cola de una lista de un elemento"
        (cola-de-flujo-o-lista '(1))
        '())
(probar "A: la cola de un flujo"
        (cabeza (cola-de-flujo-o-lista flujo-de-prueba))
        2)
(probar "A: la cola de un flujo que se termina"
        (cola-de-flujo-o-lista (cons 'z (delay '())))
        '())
(probar "A: una lista cuyos elementos son promesas no se fuerza"
        (length (cola-de-flujo-o-lista (list 1 (delay (/ 1 0)) (delay (car '())))))
        2)
(probar-error "A: la lista vacía no tiene cola"
              (cola-de-flujo-o-lista '()))
(probar "B: de un flujo"
        (primeros-de-flujo-o-lista 6 flujo-de-prueba)
        '(1 2 4 8 16 32))
(probar "B: de una lista"
        (primeros-de-flujo-o-lista 3 '(a b c d))
        '(a b c))
(probar "B: todos los de una lista"
        (primeros-de-flujo-o-lista 2 '(a b))
        '(a b))
(probar "B: una lista cuyo resto es un flujo"
        (primeros-de-flujo-o-lista 5 (cons 'a (cons 'b flujo-de-prueba)))
        '(a b 1 2 4))
(probar "B: un flujo cuya cola es una lista"
        (primeros-de-flujo-o-lista 3 (cons 1 (delay (list 2 3))))
        '(1 2 3))
(probar "B: ninguno"
        (primeros-de-flujo-o-lista 0 (cons 1 (delay (/ 1 0))))
        '())
