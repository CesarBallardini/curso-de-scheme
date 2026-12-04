; fuentes: ML-3.69
;;; propuesto
; distribuido-a-izquierda: cada elemento de l emparejado con x, que va a
; la izquierda.
; distribuido-a-derecha: cada elemento de l emparejado con x, que va a
; la derecha.
; (distribuido-a-izquierda 'x '(a b)) ; ⇒ ((x a) (x b))
; (distribuido-a-derecha '(a b) 'x) ; ⇒ ((a x) (b x))

; firma: a (lista-de b) -> (lista-de (lista a b))
(define (distribuido-a-izquierda x l)
  ...)

; firma: (lista-de a) b -> (lista-de (lista a b))
(define (distribuido-a-derecha l x)
  ...)
;;; solucion
; firma: a (lista-de b) -> (lista-de (lista a b))
(define (distribuido-a-izquierda x l)
  (if (null? l)
      '()
      (cons (list x (car l))
            (distribuido-a-izquierda x (cdr l)))))

; firma: (lista-de a) b -> (lista-de (lista a b))
(define (distribuido-a-derecha l x)
  (if (null? l)
      '()
      (cons (list (car l) x)
            (distribuido-a-derecha (cdr l) x))))
;;; pruebas
(probar "a izquierda" (distribuido-a-izquierda 'x '(a b)) '((x a) (x b)))
(probar "a derecha" (distribuido-a-derecha '(a b) 'x) '((a x) (b x)))
(probar "a izquierda, la vacía" (distribuido-a-izquierda 1 '()) '())
(probar "a derecha, la vacía" (distribuido-a-derecha '() 1) '())
(probar "con números" (distribuido-a-izquierda 0 '(1 2 3)) '((0 1) (0 2) (0 3)))
(probar "con una lista" (distribuido-a-derecha '(1) '(a b)) '((1 (a b))))
(probar "el largo no cambia" (length (distribuido-a-izquierda 'x '(a b c d))) 4)
