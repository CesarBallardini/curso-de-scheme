; fuentes: UCO13-P4-E22
;;; propuesto
; todos-entre? recibe dos cotas y una cantidad cualquiera de números más;
; responde si todos ellos están entre las cotas, extremos incluidos.
; (todos-entre? 1 10 3 5 10) ; ⇒ #t
(define (todos-entre? minimo maximo . valores)
  ...)
;;; solucion
(define (todos-entre? minimo maximo . valores)
  (cond ((null? valores) #t)
        ((or (< (car valores) minimo) (> (car valores) maximo)) #f)
        (else (apply todos-entre? minimo maximo (cdr valores)))))
;;; pruebas
(probar "(todos-entre? 1 10 3 5 10)" (todos-entre? 1 10 3 5 10) #t)
(probar "(todos-entre? 1 10)" (todos-entre? 1 10) #t)
(probar "(todos-entre? 1 10 3 11)" (todos-entre? 1 10 3 11) #f)
(probar "(todos-entre? 1 10 0 5)" (todos-entre? 1 10 0 5) #f)
(probar "(todos-entre? 0 1 1/2 1)" (todos-entre? 0 1 1/2 1) #t)
