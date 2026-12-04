; fuentes: HtDP2e-ej-8, HtDP2e-ej-17
;;; propuesto
; forma recibe el ancho y el alto de un rectángulo, y devuelve el símbolo
; alta si es más alto que ancho, ancha si es más ancho que alto, y
; cuadrada si los dos lados miden lo mismo.
(define (forma ancho alto)
  ...)
;;; solucion
(define (forma ancho alto)
  (cond ((> alto ancho) 'alta)
        ((> ancho alto) 'ancha)
        (else 'cuadrada)))
;;; pruebas
(probar "3 de ancho y 8 de alto" (forma 3 8) 'alta)
(probar "8 de ancho y 3 de alto" (forma 8 3) 'ancha)
(probar "5 por 5" (forma 5 5) 'cuadrada)
(probar "1/2 y 0.5 miden lo mismo" (forma 1/2 0.5) 'cuadrada)
(probar "2.5 de ancho y 2 de alto" (forma 2.5 2) 'ancha)
