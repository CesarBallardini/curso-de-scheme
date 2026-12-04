; fuentes: CS2500-S23-Lab6-17, COMP210-S03-HW4-5
;;; propuesto
; radios: los radios de los círculos concéntricos de un anillo, desde r y
; bajando de a paso mientras sean mayores que 0.
; circulos: las figuras (circulo n), (circulo n - 1), ..., (circulo 0).
; (radios 10 3) ; ⇒ (10 7 4 1)
; (circulos 2) ; ⇒ ((circulo 2) (circulo 1) (circulo 0))

; firma: numero numero -> (lista-de numero)
(define (radios r paso)
  ...)

; firma: natural -> (lista-de figura)
(define (circulos n)
  ...)
;;; solucion
; firma: numero numero -> (lista-de numero)
(define (radios r paso)
  (if (<= r 0)
      '()
      (cons r (radios (- r paso) paso))))

; La plantilla de los naturales, con un caso base que no es la vacía: la
; figura del 0 también va.
; firma: natural -> (lista-de figura)
(define (circulos n)
  (if (= n 0)
      (list (list 'circulo 0))
      (cons (list 'circulo n) (circulos (- n 1)))))
;;; pruebas
(probar "de a 3" (radios 10 3) '(10 7 4 1))
(probar "llega justo a 0" (radios 9 3) '(9 6 3))
(probar "un solo radio" (radios 2 5) '(2))
(probar "ningún radio" (radios 0 1) '())
(probar "fracciones" (radios 1 1/4) '(1 3/4 1/2 1/4))
(probar "tres círculos" (circulos 2) '((circulo 2) (circulo 1) (circulo 0)))
(probar "uno" (circulos 0) '((circulo 0)))
