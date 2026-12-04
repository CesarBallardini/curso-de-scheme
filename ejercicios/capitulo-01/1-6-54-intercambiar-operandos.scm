; fuentes: PY-fa22-disc11.swap
;;; propuesto
; Una llamada se representa como dato: una lista citada cuyo primer
; elemento es el operador y los demás son números, como '(- 3 10).
; intercambiada recibe una llamada con dos o más operandos. Si el primer
; operando es menor que el segundo, devuelve la llamada con esos dos
; intercambiados; si no, la devuelve igual.
(define (intercambiada llamada)
  ...)
;;; solucion
(define (intercambiada llamada)
  (if (< (cadr llamada) (caddr llamada))
      (cons (car llamada)
            (cons (caddr llamada)
                  (cons (cadr llamada) (cdddr llamada))))
      llamada))
;;; pruebas
(probar "(- 3 10)" (intercambiada '(- 3 10)) '(- 10 3))
(probar "(- 10 3) queda igual" (intercambiada '(- 10 3)) '(- 10 3))
(probar "(* 4 4) queda igual" (intercambiada '(* 4 4)) '(* 4 4))
(probar "(+ 1 2 3)" (intercambiada '(+ 1 2 3)) '(+ 2 1 3))
(probar "(/ 1/2 3/4 5)" (intercambiada '(/ 1/2 3/4 5)) '(/ 3/4 1/2 5))
