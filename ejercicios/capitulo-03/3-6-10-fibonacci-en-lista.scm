; fuentes: CHI-EJ-2.2
;;; propuesto
; primeros-fibonacci: los primeros k números de Fibonacci, empezando por
; 0 y 1, sin llamar a fibonacci para cada uno: cada número es la suma de
; los dos anteriores.
; (primeros-fibonacci 8) ; ⇒ (0 1 1 2 3 5 8 13)

; firma: natural -> (lista-de natural)
(define (primeros-fibonacci k)
  ...)
;;; solucion
; fibonacci-desde: k números, a partir de dos consecutivos a y b.
; firma: natural natural natural -> (lista-de natural)
(define (fibonacci-desde a b k)
  (if (= k 0)
      '()
      (cons a (fibonacci-desde b (+ a b) (- k 1)))))

; firma: natural -> (lista-de natural)
(define (primeros-fibonacci k)
  (fibonacci-desde 0 1 k))
;;; pruebas
(probar "ocho" (primeros-fibonacci 8) '(0 1 1 2 3 5 8 13))
(probar "ninguno" (primeros-fibonacci 0) '())
(probar "uno" (primeros-fibonacci 1) '(0))
(probar "dos" (primeros-fibonacci 2) '(0 1))
(probar "el número 50" (car (reverse (primeros-fibonacci 51))) 12586269025)
