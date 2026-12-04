; fuentes: TYS-3.1-ej3, TYS-3.1-ej4, L2-ej2, TSPL-2.6-ej3, TSPL-2.6-ej1, L1-ej5, C211-24-Lec2, CA-ej-volumen-arca
; define nombra el valor de una cuenta: el volumen de una caja, en cm³.
(define volumen-caja (* 30 20 15))
volumen-caja                        ; ⇒ 9000
(/ volumen-caja 1000)               ; ⇒ 9

; define liga un nombre al procedimiento que arma lambda.
(define mas-dos (lambda (x) (+ x 2)))
(mas-dos 5)                         ; ⇒ 7
(mas-dos -12)                       ; ⇒ -10
(mas-dos 1/2)                       ; ⇒ 5/2

; El intérprete escribe un procedimiento sin mostrar su código.
mas-dos                             ; ⇒ #<procedure>

; La forma corta: el nombre y los parámetros juntos, sin lambda.
(define (mas-tres x) (+ x 3))
(mas-tres 5)                        ; ⇒ 8
mas-tres                            ; ⇒ #<procedure>

; Un procedimiento propio se usa como uno primitivo.
(mas-dos (mas-tres 10))             ; ⇒ 15
(+ (mas-dos 1) (mas-tres 1))        ; ⇒ 7
(list (mas-dos 0) (mas-tres 0))     ; ⇒ (2 3)

; Un nombre para cada dato, y un nombre para el cálculo.
(define puntaje 37)
(define total 50)
(* 100 (/ puntaje total))           ; ⇒ 74
(define (porcentaje parte todo)
  (* 100 (/ parte todo)))
(porcentaje puntaje total)          ; ⇒ 74
(porcentaje 1 3)                    ; ⇒ 100/3
(porcentaje 1 3.0)                  ; ⇒ 33.33333333333333
