; fuentes: PY-fa19-disc10.basics
;;; propuesto
; antepuesto-a-cada-una: la lista de listas ll con x puesto delante de cada
; una de sus listas.
; (antepuesto-a-cada-una 'a '((b c) () (d))) ; ⇒ ((a b c) (a) (a d))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x ll)
  ...)
;;; solucion
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x ll)
  (if (null? ll)
      '()
      (cons (cons x (car ll)) (antepuesto-a-cada-una x (cdr ll)))))
;;; pruebas
(probar "tres listas" (antepuesto-a-cada-una 'a '((b c) () (d))) '((a b c) (a) (a d)))
(probar "ninguna lista" (antepuesto-a-cada-una 'a '()) '())
(probar "una lista vacía" (antepuesto-a-cada-una 1 '(())) '((1)))
(probar "una lista como elemento nuevo"
        (antepuesto-a-cada-una '(0) '((1) (2 3)))
        '(((0) 1) ((0) 2 3)))
(probar "la cantidad de listas no cambia"
        (length (antepuesto-a-cada-una 'x '((a) (b) (c) (d))))
        4)
