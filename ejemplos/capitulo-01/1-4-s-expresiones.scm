; fuentes: TYS-3-ej1, TYS-2.4-ej1, L5-ej4, P0-3
; Una lista de S-expresiones de todos los tipos vistos: es un dato.
(define muestras
  '(42 3/4 #t #\c "mate" mate (1 . 2) #(1 2 3) (string->number "16") (quote mate)))
(length muestras)            ; ⇒ 10
(list-ref muestras 6)        ; ⇒ (1 . 2)
(list-ref muestras 8)        ; ⇒ (string->number "16")
(list-ref muestras 9)        ; ⇒ (quote mate)

; Un programa también es una S-expresión: la llamada es una lista.
(define llamada '(string->number "16"))
(car llamada)                ; ⇒ string->number
(cadr llamada)               ; ⇒ "16"
(length llamada)             ; ⇒ 2

; Las mismas S-expresiones, escritas como formas: el intérprete las evalúa.
#\c                          ; ⇒ #\c
(string->number "16")        ; ⇒ 16
(quote mate)                 ; ⇒ mate
(define mate 'amargo)
mate                         ; ⇒ amargo

; No toda S-expresión es un programa válido.
(1 . 2)                      ; ⇒ error
