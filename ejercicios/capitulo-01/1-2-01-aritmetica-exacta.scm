; fuentes: UCO-P1-E2, TSPL-2.2.2
; Escribir el valor de cada expresión como lo escribe el intérprete. Un
; número exacto se escribe como entero o fracción (3, 3/4); uno inexacto,
; con punto decimal (3.0, 0.75). Si la expresión da un error, se escribe
; error.
;;; predecir
; Parte A. El valor de cada expresión.
(+ 7)              ; ⇒ 7
(*)                ; ⇒ 1
(- 3)              ; ⇒ -3
(/ 2)              ; ⇒ 1/2
(/ 2.)             ; ⇒ 0.5
(- 20 4 1)         ; ⇒ 15
(- 20 4. 1)        ; ⇒ 15.0
(/ 9 6)            ; ⇒ 3/2
(/ 9. 6)           ; ⇒ 1.5
(/ 90 3 5 2)       ; ⇒ 3
(/ 22.0 7)         ; ⇒ 3.142857142857143
; Con seis cifras alcanza: 3.142857 también es correcta.
(+2 3)             ; ⇒ error
; +2 es el número 2, y (2 3) aplica un número.
;;; clasificar
; Parte B. ¿El valor de la expresión es exacto o inexacto?
; opciones: exacto, inexacto
(+ 1/2 1/3)        ; ⇒ exacto
(+ 1/2 0.5)        ; ⇒ inexacto
(* 4 0.25)         ; ⇒ inexacto
(- 7 7)            ; ⇒ exacto
(/ 7 2)            ; ⇒ exacto
(/ 7.0 7)          ; ⇒ inexacto
