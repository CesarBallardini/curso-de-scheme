; fuentes: HtDP2e-ej-209
;;; propuesto
(define palabra "mate")

; Parte A.
; letras: la lista de los caracteres de palabra.
(define letras ...)
; reconstruida: la cadena armada de nuevo a partir de letras.
(define reconstruida ...)
;;; solucion
(define palabra "mate")

(define letras (string->list palabra))
(define reconstruida (list->string letras))
;;; pruebas
(probar "A: letras es una lista de caracteres" (and (list? letras) (char? (car letras))) #t)
(probar "A: letras son las de palabra, en orden" (equal? letras (string->list palabra)) #t)
(probar "A: letras tiene un elemento por carácter de palabra" (= (length letras) (string-length palabra)) #t)
(probar "A: reconstruida es una cadena" (string? reconstruida) #t)
(probar "A: reconstruida es igual a palabra" (equal? reconstruida palabra) #t)
;;; predecir
; Parte B. El valor de cada expresión: una cadena se escribe entre comillas,
; como "ato".
(list->string (cdr (string->list "gato"))) ; ⇒ "ato"
(string->list "")                        ; ⇒ ()
(list->string (list (string-ref "sol" 2) (string-ref "sol" 1) (string-ref "sol" 0))) ; ⇒ "los"
