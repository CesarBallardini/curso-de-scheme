; fuentes: 6090-HW3
;;; propuesto
; A. saldo de un capital después de una cantidad de meses, con una tasa
; mensual de interés compuesto. (saldo 1000 1/10 2) ; ⇒ 1210
(define (saldo capital tasa meses)
  ...)
; B. agregar-cifras agrega a un natural, a su derecha, las cifras de una
; lista, en orden. (agregar-cifras 12 '(3 4)) ; ⇒ 1234
(define (agregar-cifras n cifras)
  ...)
; C. divide? responde si d divide a n (d > 0, n ≥ 0), sin quotient, remainder
; ni modulo: restando d hasta pasarse o llegar a cero.
; (divide? 3 12) ; ⇒ #t
(define (divide? d n)
  ...)
;;; solucion
(define (saldo capital tasa meses)
  (if (= meses 0)
      capital
      (* (saldo capital tasa (- meses 1)) (+ 1 tasa))))
(define (agregar-cifras n cifras)
  (if (null? cifras)
      n
      (agregar-cifras (+ (* 10 n) (car cifras)) (cdr cifras))))
(define (divide? d n)
  (cond ((= n 0) #t)
        ((< n d) #f)
        (else (divide? d (- n d)))))
;;; pruebas
(probar "A: (saldo 1000 1/10 2)" (saldo 1000 1/10 2) 1210)
(probar "A: (saldo 500 1/5 0)" (saldo 500 1/5 0) 500)
(probar "A: (saldo 100 1 3)" (saldo 100 1 3) 800)
(probar "B: (agregar-cifras 12 '(3 4))" (agregar-cifras 12 '(3 4)) 1234)
(probar "B: (agregar-cifras 7 '())" (agregar-cifras 7 '()) 7)
(probar "B: (agregar-cifras 0 '(0 5))" (agregar-cifras 0 '(0 5)) 5)
(probar "C: (divide? 3 12)" (divide? 3 12) #t)
(probar "C: (divide? 5 12)" (divide? 5 12) #f)
(probar "C: (divide? 7 0)" (divide? 7 0) #t)
(probar "C: (divide? 1 9)" (divide? 1 9) #t)
