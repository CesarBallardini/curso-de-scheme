; fuentes: TSPL-3.1.1, TSPL-3.1.2
;;; propuesto
; Reescribir el cuerpo de cada procedimiento sin let, and ni or: solo con
; lambda e if, y con el mismo valor. El código original está en el
; comentario.

; 1. (define (cola-desde-cinco-tras-tres numeros)
;      (let ((desde-tres (memv 3 numeros)))
;        (and desde-tres (memv 5 desde-tres))))
(define (cola-desde-cinco-tras-tres numeros)
  ...)

; 2. (define (cola-o-unitaria x)
;      (or (memv x '(1 2 3)) (list x)))
(define (cola-o-unitaria x)
  ...)
;;; solucion
(define (cola-desde-cinco-tras-tres numeros)
  ((lambda (desde-tres)
     (if desde-tres
         (memv 5 desde-tres)
         #f))
   (memv 3 numeros)))

(define (cola-o-unitaria x)
  ((lambda (encontrada)
     (if encontrada
         encontrada
         (list x)))
   (memv x '(1 2 3))))
;;; pruebas
(probar "1: un 5 después del 3" (cola-desde-cinco-tras-tres '(1 3 4 5 6)) '(5 6))
(probar "1: el 5 justo después del 3" (cola-desde-cinco-tras-tres '(3 5)) '(5))
(probar "1: el 5 está antes del 3" (cola-desde-cinco-tras-tres '(5 1 3)) #f)
(probar "1: no hay 3" (cola-desde-cinco-tras-tres '(1 2 4 5)) #f)
(probar "1: la lista vacía" (cola-desde-cinco-tras-tres '()) #f)
(probar "2: 2 está en la lista" (cola-o-unitaria 2) '(2 3))
(probar "2: 3 está en la lista" (cola-o-unitaria 3) '(3))
(probar "2: 7 no está" (cola-o-unitaria 7) '(7))
(probar "2: un símbolo no está" (cola-o-unitaria 'a) '(a))
