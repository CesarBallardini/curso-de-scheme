; fuentes: DP-4.2-1
;;; propuesto
; En un juego de palabras, se adivina una letra y el juego responde según
; cuántas de las tres letras de una palabra secreta son esa letra.
; apariciones: cuántos de los tres caracteres c1, c2, c3 son iguales a
; letra, de 0 a 3.
; respuesta: "nada" con 0, "poco" con 1, "bastante" con 2 y "todo" con 3,
; por composición con apariciones.
; (respuesta #\a #\c #\a #\e) ; ⇒ "poco"

; firma: caracter caracter caracter caracter -> numero
(define (apariciones letra c1 c2 c3)
  ...)

; firma: caracter caracter caracter caracter -> cadena
(define (respuesta letra c1 c2 c3)
  ...)
;;; solucion
; firma: caracter caracter -> numero
(define (una-si-coincide letra c)
  (if (char=? letra c) 1 0))

; firma: caracter caracter caracter caracter -> numero
(define (apariciones letra c1 c2 c3)
  (+ (una-si-coincide letra c1)
     (una-si-coincide letra c2)
     (una-si-coincide letra c3)))

; firma: caracter caracter caracter caracter -> cadena
(define (respuesta letra c1 c2 c3)
  (case (apariciones letra c1 c2 c3)
    ((0) "nada")
    ((1) "poco")
    ((2) "bastante")
    ((3) "todo")))
;;; pruebas
(probar "(apariciones #\\a #\\c #\\a #\\e)" (apariciones #\a #\c #\a #\e) 1)
(probar "ninguna" (apariciones #\z #\o #\s #\o) 0)
(probar "dos" (apariciones #\o #\o #\s #\o) 2)
(probar "(respuesta #\\a #\\c #\\a #\\e)" (respuesta #\a #\c #\a #\e) "poco")
(probar "nada" (respuesta #\z #\o #\s #\o) "nada")
(probar "bastante" (respuesta #\o #\o #\s #\o) "bastante")
(probar "todo" (respuesta #\a #\a #\a #\a) "todo")
(probar "mayúscula y minúscula son distintas" (respuesta #\A #\a #\l #\a) "nada")
