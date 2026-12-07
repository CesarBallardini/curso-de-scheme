; fuentes: DP-2.2-4, DP-2.2-5
;;; propuesto
; Las palabras son cadenas no vacías. Sin recursión: con map.
; A. iniciales: el primer carácter de cada palabra, como caracteres.
; B. sigla: la cadena de las iniciales en mayúscula (con char-upcase y
;    list->string).
; (iniciales '("tren" "de" "las" "sierras")) ; ⇒ (#\t #\d #\l #\s)
; (sigla '("tren" "de" "las" "sierras")) ; ⇒ "TDLS"

; firma: (lista-de cadena) -> (lista-de caracter)
(define (iniciales palabras)
  ...)

; firma: (lista-de cadena) -> cadena
(define (sigla palabras)
  ...)
;;; solucion
; firma: (lista-de cadena) -> (lista-de caracter)
(define (iniciales palabras)
  (map (lambda (p) (string-ref p 0)) palabras))

; firma: (lista-de cadena) -> cadena
(define (sigla palabras)
  (list->string (map char-upcase (iniciales palabras))))
;;; alternativa un-solo-map
; La sigla con un solo recorrido: cada palabra da su inicial ya en
; mayúscula.
; firma: (lista-de cadena) -> (lista-de caracter)
(define (iniciales palabras)
  (map (lambda (p) (string-ref p 0)) palabras))

; firma: (lista-de cadena) -> cadena
(define (sigla palabras)
  (list->string (map (lambda (p) (char-upcase (string-ref p 0))) palabras)))
;;; pruebas
(probar "A: cuatro palabras" (iniciales '("tren" "de" "las" "sierras")) '(#\t #\d #\l #\s))
(probar "A: la vacía" (iniciales '()) '())
(probar "A: una letra" (iniciales '("y")) '(#\y))
(probar "A: mayúsculas y números" (iniciales '("Rosario" "2026")) '(#\R #\2))
(probar-error "A: una palabra vacía" (iniciales '("sol" "")))
(probar "B: cuatro palabras" (sigla '("tren" "de" "las" "sierras")) "TDLS")
(probar "B: ya en mayúscula" (sigla '("Banco" "Central")) "BC")
(probar "B: ninguna palabra" (sigla '()) "")
(probar "B: una palabra" (sigla '("ok")) "O")
(probar "B: tantas letras como palabras"
        (string-length (sigla '("uno" "dos" "tres" "cuatro" "cinco"))) 5)
