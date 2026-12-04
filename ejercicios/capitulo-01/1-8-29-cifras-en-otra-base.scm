; fuentes: FRBA08-G3-1.18
;;; propuesto
; Naturales en una base b ≥ 2.
; A. cantidad-en-base: cuántas cifras tiene n en base b (el 0 tiene una).
; (cantidad-en-base 255 2) ; ⇒ 8
(define (cantidad-en-base n b)
  ...)
; B. cifras-en-base: la lista de las cifras de n en base b, de la más
; significativa a la menos. (cifras-en-base 13 2) ; ⇒ (1 1 0 1)
(define (cifras-en-base n b)
  ...)
; C. de-cifras: el número que escribe una lista de cifras en base b.
; (de-cifras '(1 1 0 1) 2) ; ⇒ 13
(define (de-cifras cifras b)
  ...)
;;; solucion
(define (cantidad-en-base n b)
  (if (< n b)
      1
      (+ 1 (cantidad-en-base (quotient n b) b))))
(define (cifras-en-base n b)
  (let siguiente ((resto n) (cifras '()))
    (if (< resto b)
        (cons resto cifras)
        (siguiente (quotient resto b) (cons (remainder resto b) cifras)))))
(define (de-cifras cifras b)
  (let sumar ((resto cifras) (valor 0))
    (if (null? resto)
        valor
        (sumar (cdr resto) (+ (* valor b) (car resto))))))
;;; pruebas
(probar "A: (cantidad-en-base 255 2)" (cantidad-en-base 255 2) 8)
(probar "A: (cantidad-en-base 0 2)" (cantidad-en-base 0 2) 1)
(probar "A: (cantidad-en-base 255 16)" (cantidad-en-base 255 16) 2)
(probar "A: (cantidad-en-base 1000 10)" (cantidad-en-base 1000 10) 4)
(probar "B: (cifras-en-base 13 2)" (cifras-en-base 13 2) '(1 1 0 1))
(probar "B: (cifras-en-base 0 5)" (cifras-en-base 0 5) '(0))
(probar "B: (cifras-en-base 255 16)" (cifras-en-base 255 16) '(15 15))
(probar "C: (de-cifras '(1 1 0 1) 2)" (de-cifras '(1 1 0 1) 2) 13)
(probar "C: (de-cifras '() 2)" (de-cifras '() 2) 0)
(probar "C: ida y vuelta" (de-cifras (cifras-en-base 2026 7) 7) 2026)
