; fuentes: UA-P03-E1c, FA02-P1-1, FA02-P1-2, FA02-P1-6, C211-24-lab7
;;; propuesto
; El cifrado de César corre cada letra k lugares en el alfabeto, y al
; pasar de la z vuelve a la a. Solo se corren las 26 letras minúsculas
; de la a a la z; los demás caracteres quedan como están.
; corrido: un carácter corrido k lugares (k puede ser negativo).
; cifrada: la cadena con cada carácter corrido k lugares.
; descifrada: la cadena original, a partir de la cifrada con k.
; rot13: la cadena cifrada con k = 13.
; (cifrada 3 "hola, zorro") ; ⇒ "krod, cruur"

; firma: numero caracter -> caracter
(define (corrido k c)
  ...)

; firma: numero cadena -> cadena
(define (cifrada k s)
  ...)

; firma: numero cadena -> cadena
(define (descifrada k s)
  ...)

; firma: cadena -> cadena
(define (rot13 s)
  ...)
;;; solucion
; firma: caracter -> booleano
(define (minuscula? c)
  (and (char<=? #\a c) (char<=? c #\z)))

; La posición de la letra, de 0 a 25, se corre k lugares módulo 26.
; firma: numero caracter -> caracter
(define (corrido k c)
  (if (minuscula? c)
      (let ((posicion (- (char->integer c) (char->integer #\a))))
        (integer->char (+ (char->integer #\a) (modulo (+ posicion k) 26))))
      c))

; firma: numero (lista-de caracter) -> (lista-de caracter)
(define (corridos k cs)
  (if (null? cs)
      '()
      (cons (corrido k (car cs)) (corridos k (cdr cs)))))

; firma: numero cadena -> cadena
(define (cifrada k s)
  (list->string (corridos k (string->list s))))

; firma: numero cadena -> cadena
(define (descifrada k s)
  (cifrada (- k) s))

; firma: cadena -> cadena
(define (rot13 s)
  (cifrada 13 s))
;;; pruebas
(probar "un carácter" (corrido 3 #\a) #\d)
(probar "pasando la z" (corrido 3 #\y) #\b)
(probar "hacia atrás" (corrido -1 #\a) #\z)
(probar "otro carácter" (corrido 5 #\!) #\!)
(probar "cifrar" (cifrada 3 "hola, zorro") "krod, cruur")
(probar "descifrar" (descifrada 3 "krod, cruur") "hola, zorro")
(probar "ida y vuelta" (descifrada 7 (cifrada 7 "la clave es secreta")) "la clave es secreta")
(probar "rot13" (rot13 "mate") "zngr")
(probar "rot13 dos veces" (rot13 (rot13 "uno dos tres")) "uno dos tres")
(probar "mayúsculas quedan" (cifrada 1 "Abc") "Acd")
