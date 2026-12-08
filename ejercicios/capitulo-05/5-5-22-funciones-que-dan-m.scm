; fuentes: FRBA08-G4-1.5
;;; propuesto
; A. aplicacion-a: recibe un valor n y devuelve la función que recibe
;    una función g y da g aplicada a n.
; B. funciones-que-dan: de una lista de funciones gs, las g para las
;    que f(g(n)) es igual a m, en su orden. Sin lambda y sin recursión:
;    con filtrar, componer, igual-a y aplicacion-a.
; ((aplicacion-a 3) sucesor)                           ; ⇒ 4
; (map (aplicacion-a 10) (funciones-que-dan abs (list sucesor cuadrado doble abs -) -3 3))
;                                                      ; ⇒ (10 -10)

; De la sección 5.5.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; De la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; De la sección 5.3.
; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: numero -> numero
(define (sucesor x)
  (+ x 1))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (doble x)
  (* 2 x))

; firma: a -> ((a -> b) -> b)
(define (aplicacion-a n)
  ...)

; firma: (b -> c) (lista-de (a -> b)) a c -> (lista-de (a -> b))
(define (funciones-que-dan f gs n m)
  ...)
;;; solucion
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: a -> (a -> booleano)
(define (igual-a x)
  (lambda (y) (equal? x y)))

; firma: numero -> numero
(define (sucesor x)
  (+ x 1))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (doble x)
  (* 2 x))

; n queda guardado en la función que se devuelve.
; firma: a -> ((a -> b) -> b)
(define (aplicacion-a n)
  (lambda (g) (g n)))

; La pregunta a cada g, de derecha a izquierda: aplicarla a n, aplicar
; f al resultado y compararlo con m.
; firma: (b -> c) (lista-de (a -> b)) a c -> (lista-de (a -> b))
(define (funciones-que-dan f gs n m)
  (filtrar (componer (igual-a m) (componer f (aplicacion-a n))) gs))
;;; alternativa con-lambda
; La pregunta escrita con una lambda que nombra a g.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: numero -> numero
(define (sucesor x)
  (+ x 1))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (doble x)
  (* 2 x))

; firma: a -> ((a -> b) -> b)
(define (aplicacion-a n)
  (lambda (g) (g n)))

; firma: (b -> c) (lista-de (a -> b)) a c -> (lista-de (a -> b))
(define (funciones-que-dan f gs n m)
  (filtrar (lambda (g) (equal? (f (g n)) m)) gs))
;;; alternativa compuesta-g
; Para cada g, la composición de f con g aplicada a n.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: numero -> numero
(define (sucesor x)
  (+ x 1))

; firma: numero -> numero
(define (cuadrado x)
  (* x x))

; firma: numero -> numero
(define (doble x)
  (* 2 x))

; firma: a -> ((a -> b) -> b)
(define (aplicacion-a n)
  (lambda (g) (g n)))

; firma: (b -> c) (lista-de (a -> b)) a c -> (lista-de (a -> b))
(define (funciones-que-dan f gs n m)
  (filtrar (lambda (g) (equal? ((componer f g) n) m)) gs))
;;; pruebas
(define funciones (list sucesor cuadrado doble abs -))
(probar "A: el sucesor de 3" ((aplicacion-a 3) sucesor) 4)
(probar "A: otro n, otra función" ((aplicacion-a -5) abs) 5)
(probar "A: una lista como n" ((aplicacion-a '(a b c)) cdr) '(b c))
(probar "A: un map sobre funciones" (map (aplicacion-a 4) funciones) '(5 16 8 4 -4))
(probar "A: dos a la vez"
        (let ((en-2 (aplicacion-a 2)) (en-7 (aplicacion-a 7)))
          (list (en-2 cuadrado) (en-7 cuadrado)))
        '(4 49))
(probar "B: el ejemplo" (map (aplicacion-a 10) (funciones-que-dan abs funciones -3 3)) '(10 -10))
(probar "B: con f el sucesor"
        (map (aplicacion-a 1) (funciones-que-dan sucesor funciones 4 9)) '(2))
(probar "B: más de una, en su orden"
        (map (aplicacion-a 3) (funciones-que-dan (lambda (x) (remainder x 2)) funciones 3 0))
        '(4 6))
(probar "B: ninguna" (funciones-que-dan abs funciones 0 7) '())
(probar "B: sin funciones" (funciones-que-dan abs '() 1 1) '())
(probar "B: funciones de listas"
        (map (aplicacion-a '(1 2))
             (funciones-que-dan length (list cdr reverse (lambda (l) (cons 0 l))) '(a b c) 3))
        '((2 1)))
(probar "B: f da un booleano"
        (length (funciones-que-dan even? funciones 3 #t)) 2)
