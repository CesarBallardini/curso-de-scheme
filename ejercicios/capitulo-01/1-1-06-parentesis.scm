; fuentes: ST97-PS1
;;; propuesto
; Parte C. Corregir suma-de-cuadrados: (suma-de-cuadrados 2 3) vale 13.
(define producto (lambda (a b) (* a b)))
(define suma-de-cuadrados
  (lambda (a b)
    ...))
(define total (lambda (x y) (+ (producto x y) (suma-de-cuadrados x y))))
;;; solucion
(define producto (lambda (a b) (* a b)))
(define suma-de-cuadrados
  (lambda (a b)
    (+ (producto a a) (producto b b))))
(define total (lambda (x y) (+ (producto x y) (suma-de-cuadrados x y))))
;;; pruebas
(probar "C: (suma-de-cuadrados 2 3)" (suma-de-cuadrados 2 3) 13)
(probar "C: (suma-de-cuadrados 0 5)" (suma-de-cuadrados 0 5) 25)
(probar "C: (total 1 2)" (total 1 2) 7)
;;; predecir
; Parte A. Predecir el valor de cada expresión.
48                                       ; ⇒ 48
(- 15 (* 4 6))                           ; ⇒ -9
(> 2.5 2.25)                             ; ⇒ #t
(- (if (> 2 5) 4 9) (/ 9 6))             ; ⇒ 15/2
(* (- 12 5) (+ 1 3))                     ; ⇒ 28
(* 3 (+ 1 (/ 6 3)) (/ 4 3))              ; ⇒ 12
(* 3 (+ 1 (/ 6 3) (/ 4 3)))              ; ⇒ 13
;;; predecir
; Parte B. La sesión sigue con tres definiciones, y una de ellas tiene un
; error. Predecir el valor de cada aplicación, o escribir error si da un
; error.
(define producto (lambda (a b) (* a b)))
(define suma-de-cuadrados (lambda (a b) (+ (producto a) (producto b))))
(define total (lambda (x y) (+ (producto x y) (suma-de-cuadrados x y))))
(producto 3 4)                           ; ⇒ 12
(suma-de-cuadrados 2 3)                  ; ⇒ error
(total 1 2)                              ; ⇒ error
