; fuentes: C311-a1-13
;;; propuesto
; Un número en binario se escribe como la lista de sus bits, del menos
; significativo al más: 13, que es 1101 en binario, es (1 0 1 1).
; valor-binario: el número que representa una lista de bits.
; (valor-binario '(1 0 1 1)) ; ⇒ 13

; firma: (lista-de bit) -> numero
(define (valor-binario bits)
  ...)
;;; solucion
; firma: (lista-de bit) -> numero
(define (valor-binario bits)
  (if (null? bits)
      0
      (+ (car bits) (* 2 (valor-binario (cdr bits))))))
;;; pruebas
(probar "trece" (valor-binario '(1 0 1 1)) 13)
(probar "seis" (valor-binario '(0 1 1)) 6)
(probar "uno" (valor-binario '(1)) 1)
(probar "la lista vacía es cero" (valor-binario '()) 0)
(probar "ceros a la derecha no cambian nada" (valor-binario '(1 0 1 1 0 0)) 13)
(probar "una potencia de dos" (valor-binario '(0 0 0 0 0 0 0 0 1)) 256)
(probar "todos unos" (valor-binario '(1 1 1 1 1 1 1 1)) 255)
