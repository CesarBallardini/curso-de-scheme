; fuentes: L99-P33
;;; propuesto
; El mcd de Euclides, del ejemplo 2-6-mcd.
; firma: numero numero -> numero
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))

; coprimos?: si dos naturales positivos no tienen otro divisor común que 1.
; (coprimos? 35 64) ; ⇒ #t
; firma: numero numero -> booleano
(define (coprimos? a b)
  ...)
;;; solucion
; firma: numero numero -> numero
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))

; firma: numero numero -> booleano
(define (coprimos? a b)
  (= (mcd a b) 1))
;;; alternativa con-gcd
; firma: numero numero -> booleano
(define (coprimos? a b)
  (= (gcd a b) 1))
;;; pruebas
(probar "(coprimos? 35 64)" (coprimos? 35 64) #t)
(probar "(coprimos? 35 63): 7 divide a los dos" (coprimos? 35 63) #f)
(probar "(coprimos? 64 35): el orden no importa" (coprimos? 64 35) #t)
(probar "(coprimos? 12 18)" (coprimos? 12 18) #f)
(probar "(coprimos? 17 13): dos primos distintos" (coprimos? 17 13) #t)
(probar "(coprimos? 1 50): 1 es coprimo con todos" (coprimos? 1 50) #t)
(probar "(coprimos? 9 9)" (coprimos? 9 9) #f)
(probar "(coprimos? 832 1105)" (coprimos? 832 1105) #f)
(probar "(coprimos? 1001 1003)" (coprimos? 1001 1003) #t)
