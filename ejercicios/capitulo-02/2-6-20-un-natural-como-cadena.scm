; fuentes: CS2500-S23-Lab10-1
;;; propuesto
; El carácter de una cifra de 0 a 9.
; firma: numero -> caracter
(define (caracter-de-cifra d)
  (string-ref "0123456789" d))

; cadena-de-cifras: la cadena con las cifras decimales de un natural, sin
; number->string. La última cifra es el resto por 10, y las demás son
; las cifras del cociente por 10.
; (cadena-de-cifras 2026) ; ⇒ "2026"
; firma: numero -> cadena
(define (cadena-de-cifras n)
  ...)
;;; solucion
; firma: numero -> caracter
(define (caracter-de-cifra d)
  (string-ref "0123456789" d))

; firma: numero -> cadena
(define (cadena-de-cifras n)
  (if (< n 10)
      (string (caracter-de-cifra n))
      (string-append (cadena-de-cifras (quotient n 10))
                     (string (caracter-de-cifra (remainder n 10))))))
;;; alternativa con-el-codigo
; El código de #\0 es 48, y las cifras siguen en orden.
; firma: numero -> caracter
(define (caracter-de-cifra d)
  (integer->char (+ (char->integer #\0) d)))

; firma: numero -> cadena
(define (cadena-de-cifras n)
  (if (< n 10)
      (string (caracter-de-cifra n))
      (string-append (cadena-de-cifras (quotient n 10))
                     (string (caracter-de-cifra (remainder n 10))))))
;;; pruebas
(probar "(cadena-de-cifras 2026)" (cadena-de-cifras 2026) "2026")
(probar "(cadena-de-cifras 0)" (cadena-de-cifras 0) "0")
(probar "(cadena-de-cifras 7)" (cadena-de-cifras 7) "7")
(probar "(cadena-de-cifras 10), con un 0 al final" (cadena-de-cifras 10) "10")
(probar "(cadena-de-cifras 1000000)" (cadena-de-cifras 1000000) "1000000")
(probar "(cadena-de-cifras 90807)" (cadena-de-cifras 90807) "90807")
(probar "igual que number->string con 2 elevado a 70"
        (cadena-de-cifras (expt 2 70))
        (number->string (expt 2 70)))
