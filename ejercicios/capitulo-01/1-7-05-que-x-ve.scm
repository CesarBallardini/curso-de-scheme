; fuentes: Q1-5, TSPL-2.4.2
;;; contexto
(define x 3)
(define (siguiente x) (+ x 1))
(define (por-x y) (* x y))
;;; predecir
(siguiente 10)                           ; ⇒ 11
(por-x 10)                               ; ⇒ 30
(let ((x 100)) (por-x 2))                ; ⇒ 6
(let ((x 4)) (list x (siguiente x) (por-x x))) ; ⇒ (4 5 12)
(let ((x 12)) (+ x (let ((x (/ x 4))) (* x x)))) ; ⇒ 21
(list x (siguiente x) (let ((x (siguiente x))) (por-x x))) ; ⇒ (3 4 12)
(let ((x (por-x x))) (siguiente x))      ; ⇒ 10
