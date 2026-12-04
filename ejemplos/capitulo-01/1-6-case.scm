; fuentes: TYS-4.3-ej1, TSPL-3.5-ej7, CA-8.21
; case compara un valor con los datos de cada cláusula.
(define (numero-de-letra c)
  (case c
    ((#\a) 1)
    ((#\b) 2)
    ((#\c) 3)
    (else 4)))
(numero-de-letra #\c)            ; ⇒ 3
(numero-de-letra #\a)            ; ⇒ 1
(numero-de-letra #\z)            ; ⇒ 4

; Una cláusula puede tener varios datos.
(define (clase-de-caracter c)
  (case c
    ((#\a #\e #\i #\o #\u) 'vocal)
    ((#\0 #\1 #\2 #\3 #\4 #\5 #\6 #\7 #\8 #\9) 'digito)
    ((#\space #\newline) 'espacio)
    (else 'otro)))
(clase-de-caracter #\e)          ; ⇒ vocal
(clase-de-caracter #\7)          ; ⇒ digito
(clase-de-caracter #\space)      ; ⇒ espacio
(clase-de-caracter #\k)          ; ⇒ otro
(clase-de-caracter #\E)          ; ⇒ otro

; El mismo case, traducido a cond con memv.
(define (clase-de-caracter-2 c)
  (cond ((memv c '(#\a #\e #\i #\o #\u)) 'vocal)
        ((memv c '(#\0 #\1 #\2 #\3 #\4 #\5 #\6 #\7 #\8 #\9)) 'digito)
        ((memv c '(#\space #\newline)) 'espacio)
        (else 'otro)))
(clase-de-caracter-2 #\e)        ; ⇒ vocal
(clase-de-caracter-2 #\7)        ; ⇒ digito
(clase-de-caracter-2 #\k)        ; ⇒ otro

; La tecla del teléfono que lleva cada letra: listas de símbolos.
(define (tecla letra)
  (case letra
    ((a b c) 2)
    ((d e f) 3)
    ((g h i) 4)
    ((j k l) 5)
    ((m n o) 6)
    ((p q r s) 7)
    ((t u v) 8)
    ((w x y z) 9)
    (else 'sin-tecla)))
(tecla 'q)                       ; ⇒ 7
(tecla 'n)                       ; ⇒ 6
(tecla 'z)                       ; ⇒ 9
(tecla 'ch)                      ; ⇒ sin-tecla

; La clave se evalúa; los datos de las cláusulas no: van sin comilla.
(case (* 2 3)
  ((2 3 5 7) 'primo)
  ((1 4 6 8 9) 'compuesto)
  (else 'otro))                  ; ⇒ compuesto

; case compara con eqv?, y R5RS no garantiza que dos cadenas con el
; mismo texto sean eqv?: en el sitio no coinciden.
(case "si"
  (("si") 'afirmativo)
  (else 'no-coincide))           ; ⇒ no-coincide
