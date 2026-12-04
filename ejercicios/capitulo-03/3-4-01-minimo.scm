; fuentes: FRSF-tp3-2C2025-A-3, UA-P03-E1a, CS3-fa92-mt2-P4, ML-3.40, DP-3.2-8
;;; propuesto
; minimo: el menor de los números de una lista no vacía, sin aplicar min a
; la lista entera.
; (minimo '(5 3 8)) ; ⇒ 3
; (minimo '(7)) ; ⇒ 7

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  ...)
;;; solucion
; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (if (null? (cdr l))
      (car l)
      (let ((minimo-del-resto (minimo (cdr l))))
        (if (< (car l) minimo-del-resto)
            (car l)
            minimo-del-resto))))
;;; alternativa con-auxiliar
; menor-entre: el menor entre m y los elementos de l. La lista puede ser
; vacía: entonces el menor es m.
; firma: numero (lista-de numero) -> numero
(define (menor-entre m l)
  (cond ((null? l) m)
        ((< (car l) m) (menor-entre (car l) (cdr l)))
        (else (menor-entre m (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (menor-entre (car l) (cdr l)))
;;; alternativa con-min-de-dos
; firma: (lista-no-vacia-de numero) -> numero
(define (minimo l)
  (if (null? (cdr l))
      (car l)
      (min (car l) (minimo (cdr l)))))
;;; pruebas
(probar "un solo elemento" (minimo '(7)) 7)
(probar "en el medio" (minimo '(5 3 8)) 3)
(probar "el primero" (minimo '(2 9 4)) 2)
(probar "el último" (minimo '(9 4 1)) 1)
(probar "negativos" (minimo '(-2 -7 0)) -7)
(probar "repetido" (minimo '(4 1 6 1)) 1)
(probar "fracciones" (minimo '(1/2 1/3 2/3)) 1/3)
(probar "todos iguales" (minimo '(5 5 5)) 5)
