; fuentes: HtDP2e-ej-452, HtDP2e-ej-453, TSPL-12.4.2
;;; propuesto
; Un texto llega como una lista de caracteres, con #\newline al final de
; cada línea.
; primera-linea: los caracteres de la primera línea, sin el salto.
; sin-la-primera-linea: los caracteres que siguen al primer salto.
; palabras: las palabras del texto, como cadenas. Una palabra es un tramo
; de letras y apóstrofos; todo lo demás (espacios, saltos, signos, cifras)
; las separa.
; (palabras (string->list "calle o'higgins  1200")) ; ⇒ ("calle" "o'higgins")

; firma: (lista-de caracter) -> (lista-de caracter)
(define (primera-linea cs)
  ...)

; firma: (lista-de caracter) -> (lista-de caracter)
(define (sin-la-primera-linea cs)
  ...)

; firma: (lista-de caracter) -> (lista-de cadena)
(define (palabras cs)
  ...)
;;; solucion
; firma: (lista-de caracter) -> (lista-de caracter)
(define (primera-linea cs)
  (cond ((null? cs) '())
        ((char=? (car cs) #\newline) '())
        (else (cons (car cs) (primera-linea (cdr cs))))))

; firma: (lista-de caracter) -> (lista-de caracter)
(define (sin-la-primera-linea cs)
  (cond ((null? cs) '())
        ((char=? (car cs) #\newline) (cdr cs))
        (else (sin-la-primera-linea (cdr cs)))))

; de-palabra?: si el carácter puede ser parte de una palabra.
; firma: caracter -> booleano
(define (de-palabra? c)
  (or (char-alphabetic? c) (char=? c #\')))

; primera-palabra: los caracteres de palabra del principio.
; firma: (lista-de caracter) -> (lista-de caracter)
(define (primera-palabra cs)
  (if (and (pair? cs) (de-palabra? (car cs)))
      (cons (car cs) (primera-palabra (cdr cs)))
      '()))

; sin-la-primera-palabra: lo que sigue a esos caracteres.
; firma: (lista-de caracter) -> (lista-de caracter)
(define (sin-la-primera-palabra cs)
  (if (and (pair? cs) (de-palabra? (car cs)))
      (sin-la-primera-palabra (cdr cs))
      cs))

; Un separador se saltea; una letra empieza una palabra, que se arma
; entera y la recursión sigue después de ella.
; firma: (lista-de caracter) -> (lista-de cadena)
(define (palabras cs)
  (cond ((null? cs) '())
        ((de-palabra? (car cs))
         (cons (list->string (primera-palabra cs))
               (palabras (sin-la-primera-palabra cs))))
        (else (palabras (cdr cs)))))
;;; pruebas
(define texto (append (string->list "buen dia,") (list #\newline) (string->list "che")))
(probar "primera línea" (primera-linea texto) (string->list "buen dia,"))
(probar "sin la primera línea" (sin-la-primera-linea texto) (string->list "che"))
(probar "una sola línea" (primera-linea (string->list "hola")) (string->list "hola"))
(probar "sin salto" (sin-la-primera-linea (string->list "hola")) '())
(probar "palabras" (palabras texto) '("buen" "dia" "che"))
(probar "apóstrofos, espacios y cifras" (palabras (string->list "calle o'higgins  1200")) '("calle" "o'higgins"))
(probar "solo separadores" (palabras (string->list " , . ")) '())
(probar "ninguna" (palabras '()) '())
