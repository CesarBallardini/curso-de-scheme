; fuentes: PRE-2.1
;;; propuesto
; par-incrementado recibe un par de números y devuelve el par de cada
; componente más uno: de (3 . 7), (4 . 8).
(define (par-incrementado par)
  ...)
;;; solucion
(define (par-incrementado par)
  (cons (+ (car par) 1)
        (+ (cdr par) 1)))
;;; pruebas
(probar "de (3 . 7)" (par-incrementado '(3 . 7)) '(4 . 8))
(probar "de (0 . 0)" (par-incrementado (cons 0 0)) '(1 . 1))
(probar "con negativos" (par-incrementado '(-1 . -10)) '(0 . -9))
(probar "con racionales" (par-incrementado '(1/2 . 2/3)) '(3/2 . 5/3))
(probar "dos veces" (par-incrementado (par-incrementado '(5 . 5))) '(7 . 7))
