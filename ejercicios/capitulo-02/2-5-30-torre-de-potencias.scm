; fuentes: 6090-Q1-7
;;; propuesto
; torre: x elevado a x elevado a x ..., con n veces x, agrupando desde
; arriba: (torre 2 3) es 2 elevado a (2 elevado a 2), que es 16. Con la
; plantilla de un natural sobre n; (torre x 0) es 1, así que (torre x 1)
; es x elevado a 1. Se puede usar expt.
; (torre 2 4) ; ⇒ 65536

; firma: numero numero -> numero
(define (torre x n)
  ...)
;;; solucion
; firma: numero numero -> numero
(define (torre x n)
  (cond ((zero? n) 1)
        (else (expt x (torre x (- n 1))))))
;;; pruebas
(probar "(torre 2 3)" (torre 2 3) 16)
(probar "(torre 2 4)" (torre 2 4) 65536)
(probar "(torre 3 2)" (torre 3 2) 27)
(probar "(torre 3 3), exacto" (torre 3 3) 7625597484987)
(probar "(torre 7 1)" (torre 7 1) 7)
(probar "(torre 5 0)" (torre 5 0) 1)
(probar "con 1, siempre 1" (torre 1 10) 1)
(probar "la cantidad de cifras de (torre 2 5)" (string-length (number->string (torre 2 5))) 19729)
