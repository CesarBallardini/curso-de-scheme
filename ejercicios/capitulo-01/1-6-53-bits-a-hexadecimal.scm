; fuentes: UA-P02-E1b
;;; propuesto
; valor-binario, del ejercicio 1-5-30: el número que representan cuatro
; bits.
(define (valor-binario b3 b2 b1 b0)
  (+ (* b3 8) (* b2 4) (* b1 2) b0))

; digito-hexadecimal recibe cuatro bits y devuelve el carácter del dígito
; hexadecimal que representan: de #\0 a #\9, y de #\a a #\f para los
; valores 10 a 15. Usar char->integer e integer->char.
(define (digito-hexadecimal b3 b2 b1 b0)
  ...)
;;; solucion
(define (valor-binario b3 b2 b1 b0)
  (+ (* b3 8) (* b2 4) (* b1 2) b0))

(define (digito-hexadecimal b3 b2 b1 b0)
  (if (< (valor-binario b3 b2 b1 b0) 10)
      (integer->char (+ (char->integer #\0) (valor-binario b3 b2 b1 b0)))
      (integer->char (+ (char->integer #\a) (- (valor-binario b3 b2 b1 b0) 10)))))
;;; pruebas
(probar "0000" (digito-hexadecimal 0 0 0 0) #\0)
(probar "0111" (digito-hexadecimal 0 1 1 1) #\7)
(probar "1001" (digito-hexadecimal 1 0 0 1) #\9)
(probar "1010" (digito-hexadecimal 1 0 1 0) #\a)
(probar "1100" (digito-hexadecimal 1 1 0 0) #\c)
(probar "1111" (digito-hexadecimal 1 1 1 1) #\f)
