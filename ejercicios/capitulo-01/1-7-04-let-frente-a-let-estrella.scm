; fuentes: 61A-MT1-2.P1a-3
;;; contexto
(define a 7)
;;; predecir
(let ((m 3) (n (* m 10))) (+ m n))       ; ⇒ error
(let* ((m 3) (n (* m 10))) (+ m n))      ; ⇒ 33
(let ((a 3) (b (* a 10))) (+ a b))       ; ⇒ 73
(let* ((a 3) (b (* a 10))) (+ a b))      ; ⇒ 33
(let ((a 3)) (let ((b (* a 10))) (+ a b))) ; ⇒ 33
(let* ((a (+ a 1)) (a (* a 2))) a)       ; ⇒ 16
