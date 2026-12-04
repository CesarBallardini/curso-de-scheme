; fuentes: COMP210-S03-Lab07
;;; propuesto
; A. desde-hasta recibe un tope y un número, y devuelve la lista de los
; enteros desde ese número hasta el tope. El tope no cambia en la llamada
; recursiva. Si el número ya pasa del tope, la lista es vacía.
; (desde-hasta 5 4) ; ⇒ (4 5)
(define (desde-hasta tope i)
  ...)
; B. numeros-hasta: la lista de 1 a n, con el auxiliar como define interno,
; sin el parámetro tope (n es libre en el auxiliar).
; (numeros-hasta 5) ; ⇒ (1 2 3 4 5)
(define (numeros-hasta n)
  ...)
;;; solucion
(define (desde-hasta tope i)
  (if (> i tope)
      '()
      (cons i (desde-hasta tope (+ i 1)))))
(define (numeros-hasta n)
  (define (desde i)
    (if (> i n)
        '()
        (cons i (desde (+ i 1)))))
  (desde 1))
;;; pruebas
(probar "A: (desde-hasta 5 4)" (desde-hasta 5 4) '(4 5))
(probar "A: (desde-hasta 5 1)" (desde-hasta 5 1) '(1 2 3 4 5))
(probar "A: (desde-hasta 5 6)" (desde-hasta 5 6) '())
(probar "B: (numeros-hasta 5)" (numeros-hasta 5) '(1 2 3 4 5))
(probar "B: (numeros-hasta 1)" (numeros-hasta 1) '(1))
(probar "B: (numeros-hasta 0)" (numeros-hasta 0) '())
