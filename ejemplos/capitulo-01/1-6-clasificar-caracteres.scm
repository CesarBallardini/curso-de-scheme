; fuentes: —
; Los predicados de caracteres de R5RS.
(char-alphabetic? #\a)           ; ⇒ #t
(char-alphabetic? #\7)           ; ⇒ #f
(char-numeric? #\7)              ; ⇒ #t
(char-numeric? #\x)              ; ⇒ #f
(char-whitespace? #\space)       ; ⇒ #t
(char-whitespace? #\newline)     ; ⇒ #t
(char-whitespace? #\_)           ; ⇒ #f
(char-upper-case? #\A)           ; ⇒ #t
(char-upper-case? #\a)           ; ⇒ #f
(char-lower-case? #\a)           ; ⇒ #t
(char-lower-case? #\7)           ; ⇒ #f
(char-upper-case? #\7)           ; ⇒ #f

; Las letras del castellano también son letras.
(char-alphabetic? #\ñ)           ; ⇒ #t
(char-upper-case? #\Á)           ; ⇒ #t

; Una cláusula por predicado; el orden decide los casos que se superponen.
(define (tipo-de-caracter c)
  (cond ((char-numeric? c) 'digito)
        ((char-whitespace? c) 'espacio)
        ((char-upper-case? c) 'mayuscula)
        ((char-lower-case? c) 'minuscula)
        (else 'signo)))
(tipo-de-caracter #\Q)           ; ⇒ mayuscula
(tipo-de-caracter #\q)           ; ⇒ minuscula
(tipo-de-caracter #\5)           ; ⇒ digito
(tipo-de-caracter #\space)       ; ⇒ espacio
(tipo-de-caracter #\?)           ; ⇒ signo

; El valor de un dígito: su código menos el código de #\0.
(define (valor-del-digito c)
  (if (char-numeric? c)
      (- (char->integer c) (char->integer #\0))
      #f))
(valor-del-digito #\7)           ; ⇒ 7
(valor-del-digito #\0)           ; ⇒ 0
(valor-del-digito #\a)           ; ⇒ #f
