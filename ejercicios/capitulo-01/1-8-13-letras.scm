; fuentes: NAV-9.16
;;; propuesto
; letras devuelve la lista de las letras de una cadena, cada una como una
; cadena de un carácter. Usar string->list y map.
; (letras "sol") ; ⇒ ("s" "o" "l")
(define (letras cadena)
  ...)
;;; solucion
(define (letras cadena)
  (map string (string->list cadena)))
;;; pruebas
(probar "(letras \"sol\")" (letras "sol") '("s" "o" "l"))
(probar "(letras \"\")" (letras "") '())
(probar "(letras \"a b\")" (letras "a b") '("a" " " "b"))
(probar "(letras \"ñu\")" (letras "ñu") '("ñ" "u"))
