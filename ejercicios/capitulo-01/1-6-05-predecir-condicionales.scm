; fuentes: 61A-L1b.1, PY-sp23-lab11.wwsd, TLS-2.48-2.51
; Con dos definiciones, a y b, predecir el valor de cada expresión.
;;; contexto
(define a 4)
(define b (+ a 2))
;;; predecir
(if (and (> b a) (< b (* a b))) b a)     ; ⇒ 6
(cond ((= a 4) 'cuatro) ((= b 4) (+ 6 7 a)) (else 25)) ; ⇒ cuatro
(+ 2 (if (> b a) b a))                   ; ⇒ 8
(* (cond ((> a b) a) ((< a b) b) (else -1)) (+ a 1)) ; ⇒ 30
((if (< a b) + -) a b)                   ; ⇒ 10
(and (> a 10) (car '()))                 ; ⇒ #f
(or (> a 10) (car '()))                  ; ⇒ error
(if (= a 0) (/ b a) (/ a b))             ; ⇒ 2/3
(and a b)                                ; ⇒ 6
(or (< a 0) (> b 100))                   ; ⇒ #f
((lambda (x) (if (> x 0) x (- x))) (- a b)) ; ⇒ 2
(if b 'verdadero 'falso)                 ; ⇒ verdadero
;;; predecir
; Tres or de preguntas null? sobre listas.
(or (null? '()) (null? '(ceibo)))        ; ⇒ #t
(or (null? '(ceibo)) (null? '(tala ombu))) ; ⇒ #f
(or (null? (cdr '(ceibo))) (car '()))    ; ⇒ #t
