; fuentes: PY-sp21-ep09.repeater
;;; propuesto
; A. k-copias devuelve la lista con k copias de una expresión (un dato).
; (k-copias 3 'x) ; ⇒ (x x x)
(define (k-copias k x)
  ...)
; B. llamada-con-copias devuelve, como dato, la llamada a un procedimiento
; (un símbolo) con k copias de una expresión como argumentos.
; (llamada-con-copias '+ 3 '(* 2 2)) ; ⇒ (+ (* 2 2) (* 2 2) (* 2 2))
(define (llamada-con-copias procedimiento k x)
  ...)
;;; solucion
(define (k-copias k x)
  (if (= k 0)
      '()
      (cons x (k-copias (- k 1) x))))
(define (llamada-con-copias procedimiento k x)
  (cons procedimiento (k-copias k x)))
;;; pruebas
(probar "A: (k-copias 3 'x)" (k-copias 3 'x) '(x x x))
(probar "A: (k-copias 0 'x)" (k-copias 0 'x) '())
(probar "A: (k-copias 2 '(a b))" (k-copias 2 '(a b)) '((a b) (a b)))
(probar "B: (llamada-con-copias '+ 3 '(* 2 2))" (llamada-con-copias '+ 3 '(* 2 2)) '(+ (* 2 2) (* 2 2) (* 2 2)))
(probar "B: (llamada-con-copias 'list 0 'a)" (llamada-con-copias 'list 0 'a) '(list))
(probar "B: (llamada-con-copias (quote f) 1 3)" (llamada-con-copias 'f 1 3) '(f 3))
