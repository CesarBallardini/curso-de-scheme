; fuentes: FRBA-G1-E5
;;; propuesto
; multiplo? es la del ejercicio 1-6-01. bisiesto?: un año es bisiesto si es
; múltiplo de 4, salvo los múltiplos de 100 que no son múltiplos de 400.
; Sin if ni cond: una sola expresión con and, or y not.
; (bisiesto? 2024) ; ⇒ #t
(define (multiplo? a b)
  (= (remainder a b) 0))

; firma: numero -> booleano
(define (bisiesto? anio)
  ...)
;;; solucion
(define (multiplo? a b)
  (= (remainder a b) 0))

; firma: numero -> booleano
(define (bisiesto? anio)
  (and (multiplo? anio 4)
       (or (not (multiplo? anio 100))
           (multiplo? anio 400))))
;;; alternativa por-casos
(define (multiplo? a b)
  (= (remainder a b) 0))

; firma: numero -> booleano
(define (bisiesto? anio)
  (cond ((multiplo? anio 400) #t)
        ((multiplo? anio 100) #f)
        (else (multiplo? anio 4))))
;;; pruebas
(probar "(bisiesto? 2024)" (bisiesto? 2024) #t)
(probar "(bisiesto? 2026)" (bisiesto? 2026) #f)
(probar "1900, múltiplo de 100" (bisiesto? 1900) #f)
(probar "2000, múltiplo de 400" (bisiesto? 2000) #t)
(probar "2100" (bisiesto? 2100) #f)
(probar "1600" (bisiesto? 1600) #t)
(probar "1816" (bisiesto? 1816) #t)
