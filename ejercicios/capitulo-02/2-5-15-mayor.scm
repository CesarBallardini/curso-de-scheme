; fuentes: TLS-mayor, DP-Q6.1-4
;;; propuesto
; mayor-con-error? quiere responder si el natural n es mayor que el natural
; m, bajando los dos de a uno, pero hace sus dos preguntas en el orden
; equivocado.
(define (mayor-con-error? n m)
  (cond ((zero? m) #t)
        ((zero? n) #f)
        (else (mayor-con-error? (- n 1) (- m 1)))))

; 1. caso-que-falla: un par (n . m) de naturales para el que
;    mayor-con-error? da una respuesta equivocada.
; 2. mayor?: la versión corregida, sin >, <, >=, <= ni =.
; (mayor? 5 2) ; ⇒ #t
(define caso-que-falla ...)

; firma: numero numero -> booleano
(define (mayor? n m)
  ...)
;;; solucion
(define (mayor-con-error? n m)
  (cond ((zero? m) #t)
        ((zero? n) #f)
        (else (mayor-con-error? (- n 1) (- m 1)))))

(define caso-que-falla '(3 . 3))

; firma: numero numero -> booleano
(define (mayor? n m)
  (cond ((zero? n) #f)
        ((zero? m) #t)
        (else (mayor? (- n 1) (- m 1)))))
;;; pruebas
(probar "caso-que-falla es un par de naturales"
        (and (pair? caso-que-falla)
             (integer? (car caso-que-falla)) (exact? (car caso-que-falla))
             (>= (car caso-que-falla) 0)
             (integer? (cdr caso-que-falla)) (exact? (cdr caso-que-falla))
             (>= (cdr caso-que-falla) 0))
        #t)
(probar "mayor-con-error? se equivoca en caso-que-falla"
        (and (pair? caso-que-falla)
             (integer? (car caso-que-falla)) (exact? (car caso-que-falla))
             (>= (car caso-que-falla) 0)
             (integer? (cdr caso-que-falla)) (exact? (cdr caso-que-falla))
             (>= (cdr caso-que-falla) 0)
             (not (eq? (mayor-con-error? (car caso-que-falla) (cdr caso-que-falla))
                       (> (car caso-que-falla) (cdr caso-que-falla)))))
        #t)
(probar "(mayor? 5 2)" (mayor? 5 2) #t)
(probar "(mayor? 2 5)" (mayor? 2 5) #f)
(probar "(mayor? 3 3), números iguales" (mayor? 3 3) #f)
(probar "(mayor? 0 0)" (mayor? 0 0) #f)
(probar "(mayor? 1 0)" (mayor? 1 0) #t)
(probar "(mayor? 0 4)" (mayor? 0 4) #f)
