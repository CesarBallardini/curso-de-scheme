; fuentes: TYS-3.1-ej1, TYS-3.1-ej2, TSPL-2.5-ej1, L2-ej1, CA-ej-precio-con-impuesto
; La misma cuenta, repetida para dos precios: el precio con el 21 % de IVA.
(* 1500 121/100)                    ; ⇒ 1815
(* 2400 121/100)                    ; ⇒ 2904

; Lo que cambia de una cuenta a la otra pasa a ser un parámetro.
((lambda (precio) (* precio 121/100)) 1500)   ; ⇒ 1815
((lambda (precio) (* precio 121/100)) 2400)   ; ⇒ 2904

; lambda arma un procedimiento: una lista de parámetros y un cuerpo.
(lambda (x) (+ x 2))                ; ⇒ #<procedure>

; Se aplica en el acto, escrito como operador de una combinación.
((lambda (x) (+ x 2)) 5)            ; ⇒ 7
((lambda (x) (+ x 2)) 40)           ; ⇒ 42
((lambda (x) (* x x)) 5)            ; ⇒ 25
((lambda (base altura) (/ (* base altura) 2)) 6 5)   ; ⇒ 15

; Un argumento puede ser cualquier expresión: se evalúa antes de aplicar.
((lambda (x) (* x x)) (+ 1 2))      ; ⇒ 9

; Sin parámetros: el cuerpo se evalúa cada vez que se aplica.
(lambda () 10)                      ; ⇒ #<procedure>
((lambda () 10))                    ; ⇒ 10

; procedure? pregunta si un valor es un procedimiento.
(procedure? (lambda (x) (+ x 2)))   ; ⇒ #t
(procedure? car)                    ; ⇒ #t
(procedure? 'car)                   ; ⇒ #f
(procedure? ((lambda () 10)))       ; ⇒ #f

; Un argumento de más o de menos es un error.
((lambda (x) (+ x 2)) 5 6)          ; ⇒ error
