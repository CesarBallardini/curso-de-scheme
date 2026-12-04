; fuentes: C311-a0-3, C311-a0-2, C311-a0
;;; propuesto
; Una aproximación de π, con nombre.
(define pi 3.141592653589793)

; El área del círculo de radio dado.
(define (area-circulo radio)
  ...)
;;; solucion
(define pi 3.141592653589793)

(define (area-circulo radio)
  (* pi radio radio))
;;; alternativa con-cuadrado
(define pi 3.141592653589793)

(define (cuadrado x)
  (* x x))

(define (area-circulo radio)
  (* pi (cuadrado radio)))
;;; pruebas
(probar-aprox "radio cero" (area-circulo 0) 0 1e-9)
(probar-aprox "radio uno" (area-circulo 1) 3.141592653589793 1e-9)
(probar-aprox "radio dos" (area-circulo 2) 12.566370614359172 1e-9)
(probar-aprox "radio fraccionario" (area-circulo 1/2) 0.7853981633974483 1e-9)
