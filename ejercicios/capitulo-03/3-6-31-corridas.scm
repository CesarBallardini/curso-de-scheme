; fuentes: PY-fa22-disc13.nondecreaselist
;;; propuesto
; corridas-no-decrecientes: la lista partida en sus tramos más largos en
; los que cada número es menor o igual que el siguiente.
; (corridas-no-decrecientes '(1 3 2 5 4)) ; ⇒ ((1 3) (2 5) (4))

; firma: (lista-de numero) -> (lista-de (lista-no-vacia-de numero))
(define (corridas-no-decrecientes l)
  ...)
;;; solucion
; Como empaquetada de la sección 3.5: el primero se suma a la primera
; corrida del resto si no es mayor que su primer elemento; si no, empieza
; una corrida nueva.
; firma: (lista-de numero) -> (lista-de (lista-no-vacia-de numero))
(define (corridas-no-decrecientes l)
  (if (null? l)
      '()
      (let ((del-resto (corridas-no-decrecientes (cdr l))))
        (cond ((null? del-resto) (list (list (car l))))
              ((<= (car l) (car (car del-resto)))
               (cons (cons (car l) (car del-resto)) (cdr del-resto)))
              (else (cons (list (car l)) del-resto))))))
;;; pruebas
(probar "tres corridas" (corridas-no-decrecientes '(1 3 2 5 4)) '((1 3) (2 5) (4)))
(probar "ya ordenada" (corridas-no-decrecientes '(1 2 2 7)) '((1 2 2 7)))
(probar "decreciente" (corridas-no-decrecientes '(3 2 1)) '((3) (2) (1)))
(probar "la vacía" (corridas-no-decrecientes '()) '())
(probar "una" (corridas-no-decrecientes '(8)) '((8)))
(probar "empates" (corridas-no-decrecientes '(5 5 1 1)) '((5 5) (1 1)))
