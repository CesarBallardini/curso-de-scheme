; fuentes: C311-F15-a1-D3
;;; propuesto
; bits: un natural escrito en base 2, como lista de bits del menos
; significativo al más significativo. El 0 es la lista vacía, como en el
; ejercicio 3-4-27.
; valor-binario, del ejercicio 3-4-27, ya está escrita.
; (bits 6) ; ⇒ (0 1 1)
; (valor-binario '(0 1 1)) ; ⇒ 6

; firma: (lista-de bit) -> natural
(define (valor-binario l)
  (if (null? l)
      0
      (+ (car l) (* 2 (valor-binario (cdr l))))))

; firma: natural -> (lista-de bit)
(define (bits n)
  ...)
;;; solucion
; firma: (lista-de bit) -> natural
(define (valor-binario l)
  (if (null? l)
      0
      (+ (car l) (* 2 (valor-binario (cdr l))))))

; El bit menos significativo es el resto de dividir por 2; los demás son
; los bits de la mitad (entera).
; firma: natural -> (lista-de bit)
(define (bits n)
  (if (= n 0)
      '()
      (cons (remainder n 2) (bits (quotient n 2)))))
;;; pruebas
(probar "seis" (bits 6) '(0 1 1))
(probar "cero" (bits 0) '())
(probar "uno" (bits 1) '(1))
(probar "trece" (bits 13) '(1 0 1 1))
(probar "una potencia de 2" (bits 16) '(0 0 0 0 1))
(probar "ida y vuelta" (valor-binario (bits 2026)) 2026)
(probar "vuelta e ida" (bits (valor-binario '(1 1 0 1))) '(1 1 0 1))
