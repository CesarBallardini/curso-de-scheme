; fuentes: TYS-5.1-ej5, TSPL-2.4-ej3
; Un let puede ligar el nombre de un primitivo a otro procedimiento.
(let ((cons (lambda (x y) (+ x y))))
  (cons 1 2))                                 ; ⇒ 3
(cons 1 2)                                    ; ⇒ (1 . 2)

; Una variable del let puede ir en el lugar del operador.
(let ((f +))
  (f 2 3))                                    ; ⇒ 5
(let ((+ *))
  (+ 2 3))                                    ; ⇒ 6
(+ 2 3)                                       ; ⇒ 5

; Dentro del cuerpo, + ya no suma, ni siquiera en un let anidado.
(let ((+ *))
  (let ((doble (lambda (n) (+ n 2))))
    (doble 10)))                              ; ⇒ 20
