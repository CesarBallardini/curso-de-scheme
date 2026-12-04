; fuentes: HtDP2e-ej-398
;;; propuesto
; combinacion-lineal: dados los coeficientes (a1 a2 … an) y los valores de
; las variables (x1 x2 … xn), de igual largo, el número
; a1·x1 + a2·x2 + … + an·xn.
; (combinacion-lineal '(5 17 3) '(10 1 2)) ; ⇒ 73

; firma: (lista-de numero) (lista-de numero) -> numero
(define (combinacion-lineal coeficientes valores)
  ...)
;;; solucion
; firma: (lista-de numero) (lista-de numero) -> numero
(define (combinacion-lineal coeficientes valores)
  (if (null? coeficientes)
      0
      (+ (* (car coeficientes) (car valores))
         (combinacion-lineal (cdr coeficientes) (cdr valores)))))
;;; pruebas
(probar "tres términos" (combinacion-lineal '(5 17 3) '(10 1 2)) 73)
(probar "un término" (combinacion-lineal '(4) '(7)) 28)
(probar "sin términos" (combinacion-lineal '() '()) 0)
(probar "un coeficiente cero" (combinacion-lineal '(0 2) '(100 3)) 6)
(probar "negativos y fracciones" (combinacion-lineal '(1/2 -1) '(6 4)) -1)
