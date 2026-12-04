; fuentes: NAV-9.4, UA-P03-E1b, HtDP2e-ej-141
;;; propuesto
; Completar los huecos de las dos plantillas.
; pegadas: todas las cadenas de l, una detrás de otra, en una sola cadena.
; cadena-de-caracteres: la cadena con los caracteres de cs, en orden, sin
; usar list->string.
; (pegadas '("para" "digma" "s")) ; ⇒ "paradigmas"
; (cadena-de-caracteres '(#\s #\o #\l)) ; ⇒ "sol"

; firma: (lista-de cadena) -> cadena
(define (pegadas l)
  (if (null? l)
      ...
      (... (car l) (pegadas (cdr l)))))

; firma: (lista-de caracter) -> cadena
(define (cadena-de-caracteres cs)
  (if (null? cs)
      ...
      (string-append ... (cadena-de-caracteres (cdr cs)))))
;;; solucion
; firma: (lista-de cadena) -> cadena
(define (pegadas l)
  (if (null? l)
      ""
      (string-append (car l) (pegadas (cdr l)))))

; firma: (lista-de caracter) -> cadena
(define (cadena-de-caracteres cs)
  (if (null? cs)
      ""
      (string-append (string (car cs)) (cadena-de-caracteres (cdr cs)))))
;;; pruebas
(probar "tres cadenas" (pegadas '("para" "digma" "s")) "paradigmas")
(probar "con una vacía en el medio" (pegadas '("mate" "" "cocido")) "matecocido")
(probar "una sola" (pegadas '("sol")) "sol")
(probar "la lista vacía" (pegadas '()) "")
(probar "los espacios se conservan" (pegadas '("buen" " " "dia")) "buen dia")
(probar "tres caracteres" (cadena-de-caracteres '(#\s #\o #\l)) "sol")
(probar "con un espacio" (cadena-de-caracteres '(#\a #\space #\b)) "a b")
(probar "sin caracteres" (cadena-de-caracteres '()) "")
(probar "lo mismo que list->string"
        (cadena-de-caracteres (string->list "lambda"))
        "lambda")
