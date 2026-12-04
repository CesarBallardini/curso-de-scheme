; fuentes: PY-sp22-hw07.prune-expr
;;; propuesto
; operandos-pares recibe, como dato, una llamada: la lista de un operador y
; sus operandos. Devuelve la llamada con el operador y solo los operandos
; que están en posición par (el segundo, el cuarto, ...).
; (operandos-pares '(f a b c d)) ; ⇒ (f b d)
(define (operandos-pares llamada)
  ...)
;;; solucion
(define (operandos-pares llamada)
  (define (cada-dos l)
    (if (or (null? l) (null? (cdr l)))
        '()
        (cons (cadr l) (cada-dos (cddr l)))))
  (cons (car llamada) (cada-dos (cdr llamada))))
;;; pruebas
(probar "(operandos-pares '(f a b c d))" (operandos-pares '(f a b c d)) '(f b d))
(probar "(operandos-pares '(f a b c))" (operandos-pares '(f a b c)) '(f b))
(probar "(operandos-pares '(g x))" (operandos-pares '(g x)) '(g))
(probar "(operandos-pares '(h))" (operandos-pares '(h)) '(h))
(probar "(operandos-pares '(+ 1 (* 2 3) 4 5))" (operandos-pares '(+ 1 (* 2 3) 4 5)) '(+ (* 2 3) 5))
