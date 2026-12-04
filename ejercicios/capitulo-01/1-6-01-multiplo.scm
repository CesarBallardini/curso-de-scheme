; fuentes: FRBA-G1-E1, FRBA-G1-E2
;;; propuesto
; multiplo-de-3? recibe un entero y responde si es múltiplo de 3.
(define (multiplo-de-3? n)
  ...)

; multiplo? recibe dos enteros a y b, con b distinto de 0, y responde si
; a es múltiplo de b: (multiplo? 12 4) ⇒ #t, (multiplo? 4 12) ⇒ #f.
(define (multiplo? a b)
  ...)
;;; solucion
(define (multiplo-de-3? n)
  (= (remainder n 3) 0))

(define (multiplo? a b)
  (= (remainder a b) 0))
;;; pruebas
(probar "9 es múltiplo de 3" (multiplo-de-3? 9) #t)
(probar "10 no es múltiplo de 3" (multiplo-de-3? 10) #f)
(probar "0 es múltiplo de 3" (multiplo-de-3? 0) #t)
(probar "-6 es múltiplo de 3" (multiplo-de-3? -6) #t)
(probar "12 es múltiplo de 4" (multiplo? 12 4) #t)
(probar "4 no es múltiplo de 12" (multiplo? 4 12) #f)
(probar "7 es múltiplo de 7" (multiplo? 7 7) #t)
(probar "15 no es múltiplo de 4" (multiplo? 15 4) #f)
(probar "-15 es múltiplo de 5" (multiplo? -15 5) #t)
(probar "0 es múltiplo de 5" (multiplo? 0 5) #t)
