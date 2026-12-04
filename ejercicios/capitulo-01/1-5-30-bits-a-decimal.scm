; fuentes: UA-P02-E1a
;;; propuesto
; valor-binario recibe cuatro bits sueltos (cada uno 0 o 1), del más
; significativo al menos significativo, y devuelve el número que
; representan: (valor-binario 1 0 1 1) vale 11.
(define (valor-binario b3 b2 b1 b0)
  ...)
;;; solucion
(define (valor-binario b3 b2 b1 b0)
  (+ (* b3 8) (* b2 4) (* b1 2) b0))
;;; alternativa horner
(define (valor-binario b3 b2 b1 b0)
  (+ b0 (* 2 (+ b1 (* 2 (+ b2 (* 2 b3)))))))
;;; pruebas
(probar "1011" (valor-binario 1 0 1 1) 11)
(probar "0000" (valor-binario 0 0 0 0) 0)
(probar "1111" (valor-binario 1 1 1 1) 15)
(probar "1000" (valor-binario 1 0 0 0) 8)
(probar "0110" (valor-binario 0 1 1 0) 6)
