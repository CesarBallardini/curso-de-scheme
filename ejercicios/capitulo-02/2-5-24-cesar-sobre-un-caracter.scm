; fuentes: UA-P02-E2
;;; propuesto
; El cifrado de César reemplaza cada letra por la que está n lugares más
; adelante en el alfabeto inglés (26 letras, sin ñ), dando la vuelta: con
; n = 3, la a pasa a d y la z a c. n puede ser negativo. Las mayúsculas
; siguen mayúsculas, y lo que no es una letra de la a a la z queda igual.
; Con cuatro auxiliares chicas:
; - letra?: responde si c es una letra de la a a la z, mayúscula o minúscula;
; - primera-letra: #\a para una minúscula y #\A para una mayúscula;
; - posicion: el lugar de la letra en el alfabeto, de 0 a 25;
; - desplazada: la posición n lugares más adelante, con modulo.
; Después, cifrado y descifrado (el que deshace el cifrado con el mismo n).
; (cifrado #\z 3) ; ⇒ #\c

; firma: caracter -> booleano
(define (letra? c)
  ...)

; firma: caracter -> caracter
(define (primera-letra c)
  ...)

; firma: caracter -> numero
(define (posicion c)
  ...)

; firma: numero numero -> numero
(define (desplazada posicion-inicial n)
  ...)

; firma: caracter numero -> caracter
(define (cifrado c n)
  ...)

; firma: caracter numero -> caracter
(define (descifrado c n)
  ...)
;;; solucion
; firma: caracter -> booleano
(define (letra? c)
  (or (and (char<=? #\a c) (char<=? c #\z))
      (and (char<=? #\A c) (char<=? c #\Z))))

; firma: caracter -> caracter
(define (primera-letra c)
  (if (char<=? #\a c) #\a #\A))

; firma: caracter -> numero
(define (posicion c)
  (- (char->integer c) (char->integer (primera-letra c))))

; firma: numero numero -> numero
(define (desplazada posicion-inicial n)
  (modulo (+ posicion-inicial n) 26))

; firma: caracter numero -> caracter
(define (cifrado c n)
  (if (letra? c)
      (integer->char (+ (char->integer (primera-letra c))
                        (desplazada (posicion c) n)))
      c))

; firma: caracter numero -> caracter
(define (descifrado c n)
  (cifrado c (- n)))
;;; pruebas
(probar "(cifrado #\\a 3)" (cifrado #\a 3) #\d)
(probar "(cifrado #\\z 3), da la vuelta" (cifrado #\z 3) #\c)
(probar "una mayúscula sigue mayúscula" (cifrado #\Z 1) #\A)
(probar "hacia atrás" (cifrado #\h -1) #\g)
(probar "hacia atrás desde la a" (cifrado #\a -1) #\z)
(probar "con 26 no cambia" (cifrado #\b 26) #\b)
(probar "con 53, como con 1" (cifrado #\b 53) #\c)
(probar "un signo queda igual" (cifrado #\! 5) #\!)
(probar "la ñ queda igual" (cifrado #\ñ 2) #\ñ)
(probar "(descifrado #\\d 3)" (descifrado #\d 3) #\a)
(probar "descifrar lo cifrado" (descifrado (cifrado #\Q 10) 10) #\Q)
(probar "(posicion #\\M)" (posicion #\M) 12)
(probar "(desplazada 25 -27)" (desplazada 25 -27) 24)
