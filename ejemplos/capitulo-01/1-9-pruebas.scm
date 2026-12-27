; fuentes: —
; probar, probar-aprox y probar-error escriben una línea por prueba.
(define (cuadrado x) (* x x))
(probar "cuadrado de 5" (cuadrado 5) 25)
(probar-aprox "raíz de 2" (sqrt 2) 1.4142 0.0001)
(probar-error "car de la lista vacía" (car '()))
