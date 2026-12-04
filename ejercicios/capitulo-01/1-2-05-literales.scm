; fuentes: UCO-P1-E1
; Escribir el valor de cada expresión como lo escribe el intérprete: un
; símbolo o una lista van sin comilla delante (hola, (1 2)). Si la
; expresión da un error, se escribe error.
;;; predecir
#f                        ; ⇒ #f
7                         ; ⇒ 7
12.50                     ; ⇒ 12.5
"un ejemplo"              ; ⇒ "un ejemplo"
'dato                     ; ⇒ dato
(quote dato)              ; ⇒ dato
dato                      ; ⇒ error
'#f                       ; ⇒ #f
(quote 7)                 ; ⇒ 7
'"un ejemplo"             ; ⇒ "un ejemplo"
(* 2 3)                   ; ⇒ 6
'(* 2 3)                  ; ⇒ (* 2 3)
'(lunes martes miercoles) ; ⇒ (lunes martes miercoles)
''dato                    ; ⇒ (quote dato)
