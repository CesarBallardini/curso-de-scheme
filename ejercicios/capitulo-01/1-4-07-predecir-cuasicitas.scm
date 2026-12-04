; fuentes: PY-fa22-lab12.wwsd-quasiquote
;;; contexto
(define a 3)
(define l '(4 5))
;;; predecir
`a                      ; ⇒ a
`(a l)                  ; ⇒ (a l)
`(,a l)                 ; ⇒ (3 l)
`(a ,(+ a 1))           ; ⇒ (a 4)
`(,l)                   ; ⇒ ((4 5))
`(,@l)                  ; ⇒ (4 5)
`(1 ,l 6)               ; ⇒ (1 (4 5) 6)
`(1 ,@l 6)              ; ⇒ (1 4 5 6)
`(,@l ,@l)              ; ⇒ (4 5 4 5)
`(+ ,a ,@l)             ; ⇒ (+ 3 4 5)
`(a (b ,a))             ; ⇒ (a (b 3))
`(,(car l) . ,(cadr l)) ; ⇒ (4 . 5)
`(x ,'(y z))            ; ⇒ (x (y z))
`(1 ,@'() 2)            ; ⇒ (1 2)
(car `(,a))             ; ⇒ 3
`(,b)                   ; ⇒ error
