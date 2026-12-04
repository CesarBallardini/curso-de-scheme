; fuentes: NAV-12.3
;;; propuesto
; con-espacios recibe una cadena y un carácter, y devuelve la cadena con
; cada aparición del carácter cambiada por un espacio. Usa map, que
; presenta la sección 1.8; aquí se usa sin cambiarlo.
(define (con-espacios cadena c)
  (list->string
   (map (lambda (x) (if (char=? x c) #\space x))
        (string->list cadena))))

; reemplazado recibe una cadena y un carácter, en cualquier orden, y
; devuelve lo mismo que con-espacios. Si los argumentos no son una cadena
; y un carácter, devuelve #f.
(define (reemplazado a b)
  ...)
;;; solucion
(define (con-espacios cadena c)
  (list->string
   (map (lambda (x) (if (char=? x c) #\space x))
        (string->list cadena))))

(define (reemplazado a b)
  (cond ((and (string? a) (char? b)) (con-espacios a b))
        ((and (char? a) (string? b)) (con-espacios b a))
        (else #f)))
;;; pruebas
(probar "cadena primero" (reemplazado "a-b-c" #\-) "a b c")
(probar "carácter primero" (reemplazado #\- "a-b-c") "a b c")
(probar "el carácter no está" (reemplazado "hola" #\x) "hola")
(probar "dos caracteres" (reemplazado #\a #\b) #f)
(probar "dos cadenas" (reemplazado "ab" "cd") #f)
(probar "un número" (reemplazado 5 #\a) #f)
