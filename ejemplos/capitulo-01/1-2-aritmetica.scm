; fuentes: TYS-2.1.2-ej6, TYS-2.1.2-ej4, TYS-2.1.2-ej5, TYS-2.1.2-ej7, TYS-2.1.2-ej8, TYS-2.1.2-ej9, TSPL-2.2-ej2, TEC-EX-01..04, C211-24-Lec1
; Las cuatro operaciones aceptan varios argumentos.
(+ 1 2 3)                  ; ⇒ 6
(- 10 4 1)                 ; ⇒ 5
(* 2 3 4)                  ; ⇒ 24
(/ 60 3 5)                 ; ⇒ 4
(- 5.5 2)                  ; ⇒ 3.5

; La división de enteros es exacta: da un entero o una fracción.
(/ 6 3)                    ; ⇒ 2
(/ 22 7)                   ; ⇒ 22/7

; Con un solo argumento, - da el opuesto y / el recíproco.
(- 4)                      ; ⇒ -4
(/ 4)                      ; ⇒ 1/4

; Combinaciones anidadas: primero las de adentro.
(+ (* 2 3 4) (* 5 4))      ; ⇒ 44
(- 2 (* 4 1/3))            ; ⇒ 2/3
(/ (* 6/7 7/2) (- 4.5 1.5))  ; ⇒ 1.0

; Comparaciones, también con varios argumentos.
(= 42 42.0)                ; ⇒ #t
(< 3 2)                    ; ⇒ #f
(>= 4.5 3)                 ; ⇒ #t
(< 1 2 3)                  ; ⇒ #t
(< 1 3 2)                  ; ⇒ #f

; max, min, abs y expt.
(max 1 3 4 2 3)            ; ⇒ 4
(min 1 3 4 2 3)            ; ⇒ 1
(abs 3)                    ; ⇒ 3
(abs -4)                   ; ⇒ 4
(expt 2 10)                ; ⇒ 1024
(expt 2 100)               ; ⇒ 1267650600228229401496703205376
(expt 4 1/2)               ; ⇒ 2.0

; Predicados numéricos: comparan con cero o preguntan por la paridad.
(zero? (- 7 7))            ; ⇒ #t
(zero? 0.0)                ; ⇒ #t
(positive? 1/1000)         ; ⇒ #t
(negative? 0)              ; ⇒ #f
(even? 10)                 ; ⇒ #t
(odd? 10)                  ; ⇒ #f

; = solo compara números.
(= 42 #f)                  ; ⇒ error
