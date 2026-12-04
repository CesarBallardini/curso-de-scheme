; fuentes: TSPL-12.5.1, DP-3.2-9, DP-3.3-3
;;; propuesto
; Sin number->string:
; cifras: las cifras decimales de un natural, de la más significativa a la
; menos; el 0 tiene una cifra, el 0.
; escritura-de-entero: un entero escrito como cadena, con "-" si es
; negativo.
; escritura-de-racional: un racional exacto escrito como cadena, como
; "-3/4"; si es entero, sin denominador.
; (cifras 2026) ; ⇒ (2 0 2 6)
; (escritura-de-entero -45) ; ⇒ "-45"
; (escritura-de-racional 6/8) ; ⇒ "3/4"

; firma: natural -> (lista-de natural)
(define (cifras n)
  ...)

; firma: entero -> cadena
(define (escritura-de-entero n)
  ...)

; firma: racional -> cadena
(define (escritura-de-racional q)
  ...)
;;; solucion
; La última cifra es el resto de dividir por 10; las anteriores son las
; cifras del cociente.
; firma: natural -> (lista-de natural)
(define (cifras n)
  (if (< n 10)
      (list n)
      (append (cifras (quotient n 10)) (list (remainder n 10)))))

; Cada cifra se convierte en su carácter: los caracteres de #\0 a #\9 son
; consecutivos.
; firma: (lista-de natural) -> (lista-de caracter)
(define (caracteres-de-cifras l)
  (if (null? l)
      '()
      (cons (integer->char (+ (char->integer #\0) (car l)))
            (caracteres-de-cifras (cdr l)))))

; firma: natural -> cadena
(define (escritura-de-natural n)
  (list->string (caracteres-de-cifras (cifras n))))

; firma: entero -> cadena
(define (escritura-de-entero n)
  (if (< n 0)
      (string-append "-" (escritura-de-natural (- n)))
      (escritura-de-natural n)))

; firma: racional -> cadena
(define (escritura-de-racional q)
  (if (= (denominator q) 1)
      (escritura-de-entero q)
      (string-append (escritura-de-entero (numerator q))
                     "/"
                     (escritura-de-natural (denominator q)))))
;;; pruebas
(probar "cifras" (cifras 2026) '(2 0 2 6))
(probar "cifras del 0" (cifras 0) '(0))
(probar "cifras del 7" (cifras 7) '(7))
(probar "entero" (escritura-de-entero 2026) "2026")
(probar "negativo" (escritura-de-entero -45) "-45")
(probar "cero" (escritura-de-entero 0) "0")
(probar "como number->string" (escritura-de-entero 1000001) (number->string 1000001))
(probar "racional" (escritura-de-racional 6/8) "3/4")
(probar "racional negativo" (escritura-de-racional -7/3) "-7/3")
(probar "racional entero" (escritura-de-racional 10/2) "5")
