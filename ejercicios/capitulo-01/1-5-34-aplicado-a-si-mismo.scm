; fuentes: TSPL-2.6.1
;;; contexto
(define (doble-con f x) (f x x))
;;; predecir
(doble-con + 21)                         ; ⇒ 42
(doble-con doble-con +)                  ; ⇒ error
(doble-con doble-con doble-con)          ; ⇒ no-termina
(doble-con (lambda (a b) 'x) doble-con)  ; ⇒ x
((doble-con (lambda (a b) a) car) '(1 2)) ; ⇒ 1
(doble-con (lambda (a b) (doble-con + a)) 3) ; ⇒ 6
