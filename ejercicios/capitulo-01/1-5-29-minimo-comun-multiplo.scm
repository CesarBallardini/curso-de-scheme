; fuentes: FRBA-G1-E9
;;; propuesto
; mcm recibe dos enteros positivos y devuelve su mínimo común múltiplo.
; Usar gcd, el máximo común divisor, que es primitivo: a·b = mcd·mcm.
(define (mcm a b)
  ...)
;;; solucion
(define (mcm a b)
  (/ (* a b) (gcd a b)))
;;; alternativa con-lcm
(define (mcm a b)
  (lcm a b))
;;; pruebas
(probar "mcm de 4 y 6" (mcm 4 6) 12)
(probar "mcm de 7 y 5" (mcm 7 5) 35)
(probar "mcm de 12 y 18" (mcm 12 18) 36)
(probar "mcm de 9 y 3" (mcm 9 3) 9)
(probar "mcm de 8 y 8" (mcm 8 8) 8)
