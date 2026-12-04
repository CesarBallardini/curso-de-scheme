; fuentes: UCO13-P4-E21
;;; propuesto
; apariciones recibe un elemento y una cantidad cualquiera de argumentos
; más; devuelve cuántas veces aparece el elemento entre esos argumentos.
; (apariciones 'a 'b 'a 'c 'a) ; ⇒ 2
(define (apariciones x . otros)
  ...)
;;; solucion
(define (apariciones x . otros)
  (cond ((null? otros) 0)
        ((equal? x (car otros)) (+ 1 (apply apariciones x (cdr otros))))
        (else (apply apariciones x (cdr otros)))))
;;; pruebas
(probar "(apariciones 'a 'b 'a 'c 'a)" (apariciones 'a 'b 'a 'c 'a) 2)
(probar "(apariciones 'a)" (apariciones 'a) 0)
(probar "(apariciones 3 1 2)" (apariciones 3 1 2) 0)
(probar "(apariciones '(1) '(1) '(2) '(1))" (apariciones '(1) '(1) '(2) '(1)) 2)
(probar "(apariciones \"x\" \"x\" \"x\")" (apariciones "x" "x" "x") 2)
