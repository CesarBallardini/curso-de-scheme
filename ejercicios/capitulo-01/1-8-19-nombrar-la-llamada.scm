; fuentes: C311-a0-10
;;; propuesto
; En los dos, el resultado de la llamada recursiva se nombra en un let y se
; usa desde el nombre.
; A. suma-de-impares: la suma de los primeros n números impares.
; (suma-de-impares 4) ; ⇒ 16, que es 1 + 3 + 5 + 7
(define (suma-de-impares n)
  (if (= n 0)
      0
      (let ((anterior ...))
        ...)))
; B. mayor-y-menor devuelve el par (mayor . menor) de una lista no vacía.
; (mayor-y-menor '(4 9 2)) ; ⇒ (9 . 2)
(define (mayor-y-menor l)
  ...)
;;; solucion
(define (suma-de-impares n)
  (if (= n 0)
      0
      (let ((anterior (suma-de-impares (- n 1))))
        (+ anterior (- (* 2 n) 1)))))
(define (mayor-y-menor l)
  (if (null? (cdr l))
      (cons (car l) (car l))
      (let ((resto (mayor-y-menor (cdr l))))
        (cons (max (car l) (car resto))
              (min (car l) (cdr resto))))))
;;; pruebas
(probar "A: (suma-de-impares 4)" (suma-de-impares 4) 16)
(probar "A: (suma-de-impares 0)" (suma-de-impares 0) 0)
(probar "A: (suma-de-impares 1)" (suma-de-impares 1) 1)
(probar "A: (suma-de-impares 10)" (suma-de-impares 10) 100)
(probar "B: (mayor-y-menor '(4 9 2))" (mayor-y-menor '(4 9 2)) '(9 . 2))
(probar "B: (mayor-y-menor '(5))" (mayor-y-menor '(5)) '(5 . 5))
(probar "B: (mayor-y-menor '(-1 -8 -3))" (mayor-y-menor '(-1 -8 -3)) '(-1 . -8))
