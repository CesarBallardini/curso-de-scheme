; fuentes: HtDP2e-ej-37, HtDP2e-ej-38, HtDP2e-ej-34, HtDP2e-ej-35, DP-ej-anotaciones, DP-Q4.2-1, DP-Q4.2-2
;;; propuesto
; Diseñar con la receta dos funciones que reciben una cadena no vacía:
; sin-primer-caracter devuelve la cadena sin su primer carácter, y
; sin-ultimo-caracter, sin el último. Completar el propósito, escribir
; los ejemplos con probar y después la definición. La firma, como dato, se
; escribe en la tabla de abajo.

; firma: cadena -> cadena
; propósito: ...
(define (sin-primer-caracter s)
  ...)
; (probar "..." (sin-primer-caracter "mate") ...)

; firma: cadena -> cadena
; propósito: ...
(define (sin-ultimo-caracter s)
  ...)
; (probar "..." (sin-ultimo-caracter "mate") ...)
;;; solucion
; firma: cadena -> cadena
; propósito: la cadena s sin su primer carácter.
; precondición: s no es vacía.
(define (sin-primer-caracter s)
  (substring s 1 (string-length s)))
(probar "sin la m de mate" (sin-primer-caracter "mate") "ate")
(probar "de una sola letra queda la vacía" (sin-primer-caracter "a") "")
(probar "un espacio también es un carácter" (sin-primer-caracter " sol") "sol")

; firma: cadena -> cadena
; propósito: la cadena s sin su último carácter.
; precondición: s no es vacía.
(define (sin-ultimo-caracter s)
  (substring s 0 (- (string-length s) 1)))
(probar "sin la e de mate" (sin-ultimo-caracter "mate") "mat")
(probar "de una sola letra queda la vacía" (sin-ultimo-caracter "a") "")
(probar "con tilde al final" (sin-ultimo-caracter "Paraná") "Paran")
;;; alternativa con-listas
; firma: cadena -> cadena
(define (sin-primer-caracter s)
  (list->string (cdr (string->list s))))

; firma: cadena -> cadena
(define (sin-ultimo-caracter s)
  (list->string (reverse (cdr (reverse (string->list s))))))
;;; pruebas
(probar "(sin-primer-caracter \"mate\")" (sin-primer-caracter "mate") "ate")
(probar "(sin-ultimo-caracter \"mate\")" (sin-ultimo-caracter "mate") "mat")
(probar "sin el primero de una letra" (sin-primer-caracter "a") "")
(probar "sin el último de una letra" (sin-ultimo-caracter "a") "")
(probar "sin el primero de \"Paraná\"" (sin-primer-caracter "Paraná") "araná")
(probar "sin el último de \"Paraná\"" (sin-ultimo-caracter "Paraná") "Paran")
(probar "un espacio adelante" (sin-primer-caracter " sol") "sol")
(probar "un espacio atrás" (sin-ultimo-caracter "sol ") "sol")
(probar "el resultado es una cadena" (string? (sin-primer-caracter "ab")) #t)
;;; escribir
; ? La firma de sin-primer-caracter, como dato.
'(cadena -> cadena)
; Entra una cadena y sale otra cadena, más corta. La firma no dice cuánto más corta: eso lo dice el propósito.
; ? La firma de sin-ultimo-caracter.
'(cadena -> cadena)
; La misma firma que la anterior: dos funciones distintas pueden tener la misma firma. Lo que las distingue es el propósito y los ejemplos.
; ? La firma de primer-caracter, del ejercicio 1-5-14: el primer carácter
;   de una cadena no vacía.
'(cadena -> caracter)
; Sale un carácter, no una cadena de una letra: #\m y "m" son de tipos distintos.
; ? La firma de ultimo-caracter, del mismo ejercicio.
'(cadena -> caracter)
; Igual que primer-caracter. Que la cadena no pueda ser vacía no entra en la firma: es la precondición.
