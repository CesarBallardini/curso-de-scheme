; fuentes: TLS-1.1-1.19
; En este ejercicio, un átomo es una S-expresión que no es un par: un
; número, un booleano, un carácter, una cadena, un símbolo o la lista
; vacía. Es la definición del curso (el predicado atomo? del ejercicio
; 1-6-14).
;;; clasificar
; Parte A. Cada texto se lee como lo leería el intérprete, sin evaluarlo.
; Todo átomo y toda lista son también S-expresiones; elegir a qué otra
; clase pertenece cada texto: «átomo», «lista», «átomo y lista», «solo
; S-expresión» (un par que no es una lista) o «ninguna», si el texto no
; es una sola S-expresión.
; opciones: átomo, lista, átomo y lista, solo S-expresión, ninguna
ceibo                       ; ⇒ átomo
1810                        ; ⇒ átomo
"\"ombú\""                  ; ⇒ átomo
; Una cadena: aunque tenga varios caracteres, no es un par.
%mate*                      ; ⇒ átomo
(ceibo)                     ; ⇒ lista
(ceibo tala espinillo)      ; ⇒ lista
"(ceibo tala) espinillo"    ; ⇒ ninguna
; Dos S-expresiones, una lista y un símbolo, no una.
((ceibo tala) espinillo)    ; ⇒ lista
()                          ; ⇒ átomo y lista
(() () ())                  ; ⇒ lista
(ceibo . tala)              ; ⇒ solo S-expresión
;;; predecir
; Parte B. length cuenta las S-expresiones del primer nivel de una
; lista, y cadr da la segunda.
(define arboles '(((ceibo) tala) ((ombu) (sauce jacaranda)) espinillo))
(length arboles)            ; ⇒ 3
(cadr arboles)              ; ⇒ ((ombu) (sauce jacaranda))
(length '(() () ()))        ; ⇒ 3
