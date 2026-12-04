; fuentes: FRBA-G3-E3
;;; propuesto
; combinacion recibe un par de números (a . b) y devuelve su producto si
; a es menor que b, el doble de a si son iguales, y la diferencia a - b
; si a es mayor.
(define (combinacion par)
  ...)
;;; solucion
(define (combinacion par)
  (cond ((< (car par) (cdr par)) (* (car par) (cdr par)))
        ((= (car par) (cdr par)) (* 2 (car par)))
        (else (- (car par) (cdr par)))))
;;; pruebas
(probar "menor: 3 y 5" (combinacion '(3 . 5)) 15)
(probar "iguales: 4 y 4" (combinacion '(4 . 4)) 8)
(probar "mayor: 9 y 2" (combinacion '(9 . 2)) 7)
(probar "menor con negativos: -2 y 3" (combinacion '(-2 . 3)) -6)
(probar "mayor con racionales" (combinacion '(1/2 . 1/3)) 1/6)
