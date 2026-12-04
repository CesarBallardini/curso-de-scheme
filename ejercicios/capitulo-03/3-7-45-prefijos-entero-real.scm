; fuentes: DP-4.1-4
;;; propuesto
; En Scheme, un número puede llevar prefijos: #b (base 2), #o (base 8),
; #d (base 10) y #x (base 16) dicen la base; #e (exacto) e #i (inexacto),
; la exactitud. Pueden ir los dos, en cualquier orden: "#x#i10" vale 16.0.
; Sin string->number, leer un entero con prefijos:
; valor-de-digito: el valor de un dígito, de #\0 a #\9 y de #\a a #\f
; (también en mayúscula).
; en-base-desde: el valor de los dígitos de l en la base dada, leídos con
; un acumulador.
; Invariante: (en-base-desde l base leido) es el número que se lee si se
; escriben los dígitos de leido seguidos de los de l, en esa base
; numero-con-prefijos-desde: lee los prefijos de l, de a dos caracteres,
; llevando la base y si es inexacto; después, un signo optativo y los
; dígitos.
; numero-con-prefijos: con base 10 y exacto, que es lo que vale sin
; prefijos.
; (numero-con-prefijos (string->list "#xff")) ; ⇒ 255
; (numero-con-prefijos (string->list "#i12")) ; ⇒ 12.0

; firma: caracter -> natural
(define (valor-de-digito c)
  ...)

; firma: (lista-de caracter) natural natural -> natural
(define (en-base-desde l base leido)
  ...)

; firma: (lista-de caracter) natural booleano -> numero
(define (numero-con-prefijos-desde l base inexacto?)
  ...)

; firma: (lista-de caracter) -> numero
(define (numero-con-prefijos l)
  ...)
;;; solucion
; firma: caracter -> natural
(define (valor-de-digito c)
  (let ((d (char-downcase c)))
    (if (char-numeric? d)
        (- (char->integer d) (char->integer #\0))
        (+ 10 (- (char->integer d) (char->integer #\a))))))

; Invariante: (en-base-desde l base leido) es el número que se lee si se
; escriben los dígitos de leido seguidos de los de l, en esa base
; firma: (lista-de caracter) natural natural -> natural
(define (en-base-desde l base leido)
  (if (null? l)
      leido
      (en-base-desde (cdr l) base (+ (* base leido) (valor-de-digito (car l))))))

; entero-en-base: un signo optativo y los dígitos.
; firma: (lista-de caracter) natural -> entero
(define (entero-en-base l base)
  (cond ((char=? (car l) #\-) (- (en-base-desde (cdr l) base 0)))
        ((char=? (car l) #\+) (en-base-desde (cdr l) base 0))
        (else (en-base-desde l base 0))))

; base-de-prefijo: la base que indica la letra de un prefijo, o #f si la
; letra es de exactitud.
; firma: caracter -> natural o #f
(define (base-de-prefijo letra)
  (case (char-downcase letra)
    ((#\b) 2)
    ((#\o) 8)
    ((#\d) 10)
    ((#\x) 16)
    (else #f)))

; firma: (lista-de caracter) natural booleano -> numero
(define (numero-con-prefijos-desde l base inexacto?)
  (cond ((char=? (car l) #\#)
         (let ((letra (car (cdr l))))
           (numero-con-prefijos-desde (cdr (cdr l))
                                      (or (base-de-prefijo letra) base)
                                      (cond ((char-ci=? letra #\i) #t)
                                            ((char-ci=? letra #\e) #f)
                                            (else inexacto?)))))
        (inexacto? (exact->inexact (entero-en-base l base)))
        (else (entero-en-base l base))))

; firma: (lista-de caracter) -> numero
(define (numero-con-prefijos l)
  (numero-con-prefijos-desde l 10 #f))
;;; pruebas
(define (leido s)
  (numero-con-prefijos (string->list s)))
(probar "un dígito" (valor-de-digito #\7) 7)
(probar "una letra" (valor-de-digito #\c) 12)
(probar "una mayúscula" (valor-de-digito #\F) 15)
(probar "en base 2 desde lo leído" (en-base-desde '(#\1 #\1) 2 1) 7)
(probar "sin prefijos" (leido "42") 42)
(probar "hexadecimal" (leido "#xff") 255)
(probar "binario" (leido "#b101") 5)
(probar "octal y negativo" (leido "#o-17") -15)
(probar "decimal" (leido "#d+90") 90)
(probar "inexacto" (leido "#i12") 12.0)
(probar "inexacto y hexadecimal" (leido "#x#i10") 16.0)
(probar "en el otro orden" (leido "#i#x10") 16.0)
(probar "exacto" (leido "#e#b11") 3)
(probar "como string->number" (leido "#XAB") (string->number "#XAB"))
