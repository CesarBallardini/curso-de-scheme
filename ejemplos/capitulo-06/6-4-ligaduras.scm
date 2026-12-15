; fuentes: ML-8-ej1, ROJ-1.1-libres-ligadas, BB-1-beta, BB-2.4, TAPL-5.1-alcance, TAPL-5.3-terminos
; La x del cuerpo está ligada por el lambda: renombrarla en los dos
; lugares no cambia el procedimiento.
((lambda (x) (* x x)) 7)                      ; ⇒ 49
((lambda (u) (* u u)) 7)                      ; ⇒ 49

; Una variable libre toma su valor de afuera del lambda.
(define y 10)
((lambda (x) (+ x y)) 1)                      ; ⇒ 11

; Renombrar x como y la captura: ahora las dos son el parámetro.
((lambda (y) (+ y y)) 1)                      ; ⇒ 2

; La misma variable, libre en un lugar y ligada en otro.
(define x 100)
(list x ((lambda (x) (+ x 1)) 5))             ; ⇒ (100 6)

; En un let, la expresión de la variable está afuera de su alcance:
; esa x es la global, y la del cuerpo es la del let.
(let ((x (+ x 1)))
  (* x 2))                                    ; ⇒ 202

; Cada aparición se refiere al lambda más cercano que liga su nombre.
(((lambda (x) (lambda (x) (* x 10))) 1) 2)   ; ⇒ 20
(((lambda (x) (lambda (z) (* x 10))) 1) 2)   ; ⇒ 10

; + y * también son variables libres: su valor viene del entorno global.
((lambda (+) (+ 2 3)) *)                      ; ⇒ 6
