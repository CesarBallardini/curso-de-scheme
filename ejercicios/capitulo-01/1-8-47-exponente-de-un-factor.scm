; fuentes: CA-2.12, CA-6.7
;;; propuesto
; A. exponente-de-2: cuántas veces se puede dividir por 2, sin resto, un
; entero positivo. (exponente-de-2 40) ; ⇒ 3, porque 40 = 2³ · 5
(define (exponente-de-2 m)
  ...)
; B. exponente-de-factor: lo mismo para cualquier base b > 1: el mayor k tal
; que b^k divide a m (m > 0).
; (exponente-de-factor 3 54) ; ⇒ 3, porque 54 = 3³ · 2
(define (exponente-de-factor b m)
  ...)
;;; solucion
(define (exponente-de-2 m)
  (if (odd? m)
      0
      (+ 1 (exponente-de-2 (quotient m 2)))))
(define (exponente-de-factor b m)
  (if (= (remainder m b) 0)
      (+ 1 (exponente-de-factor b (quotient m b)))
      0))
;;; pruebas
(probar "A: (exponente-de-2 40)" (exponente-de-2 40) 3)
(probar "A: (exponente-de-2 7)" (exponente-de-2 7) 0)
(probar "A: (exponente-de-2 1)" (exponente-de-2 1) 0)
(probar "A: (exponente-de-2 1024)" (exponente-de-2 1024) 10)
(probar "B: (exponente-de-factor 3 54)" (exponente-de-factor 3 54) 3)
(probar "B: (exponente-de-factor 5 54)" (exponente-de-factor 5 54) 0)
(probar "B: (exponente-de-factor 10 1000)" (exponente-de-factor 10 1000) 3)
(probar "B: (exponente-de-factor 2 40)" (exponente-de-factor 2 40) 3)
