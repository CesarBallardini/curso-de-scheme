; fuentes: Q1-2, Q1-3, FA02-Q1-1, CA-1.3
;;; contexto
(define mas +)
(define por *)
;;; predecir
; Parte A. Dos nombres nuevos para la suma y el producto, mas y por.
; Este lambda llama + y * a sus dos parámetros, y se aplica a por y a
; mas, en ese orden. Su valor, con cinco cuerpos distintos:
((lambda (+ *) (+ 2 3)) por mas)              ; ⇒ 6
((lambda (+ *) (* 2 3)) por mas)              ; ⇒ 5
((lambda (+ *) (mas 2 3)) por mas)            ; ⇒ 5
((lambda (+ *) (+ (* 1 2) 3)) por mas)        ; ⇒ 9
((lambda (+ *) (- (+ 4 5) (* 4 5))) por mas)  ; ⇒ 11
;;; predecir
; Parte B. Un parámetro puede llamarse como una primitiva.
((lambda (+) (+ 4 5)) *)                      ; ⇒ 20
((lambda (+ x) (+ x x)) list 'eco)            ; ⇒ (eco eco)
((lambda (+) (- 10 (+ 2 3))) max)             ; ⇒ 7
((lambda (x +) (+ x)) 3 -)                    ; ⇒ -3
((lambda (car) (car '(1 2))) cdr)             ; ⇒ (2)
((lambda (+) (+ 1 2)) 7)                      ; ⇒ error
;;; predecir
; Parte C. Dos nombres para un mismo procedimiento.
(define al-cuadrado (lambda (x) (* x x)))
(define potencia-2 al-cuadrado)
(potencia-2 7)                                ; ⇒ 49
(eq? potencia-2 al-cuadrado)                  ; ⇒ #t
;;; clasificar
; Si después, en la misma sesión, se escribiera
; (define al-cuadrado (lambda (x) (+ x 2))), ¿cuánto valdría cada
; expresión? La tabla no ejecuta esa definición: se responde pensando.
; opciones: 9, 49, error
"(al-cuadrado 7)"                             ; ⇒ 9
"(potencia-2 7)"                              ; ⇒ 49
; potencia-2 guarda el procedimiento que valía al-cuadrado cuando se
; definió, no el nombre.
