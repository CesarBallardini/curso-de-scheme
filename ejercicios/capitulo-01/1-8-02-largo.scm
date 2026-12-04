; fuentes: L99-P04, FRSF-guia2-ej3, TSPL-2.8-ej2, TLS-length
;;; propuesto
; largo devuelve la cantidad de elementos de una lista, sin usar length.
; (largo '(a b c)) ; ⇒ 3
(define (largo l)
  ...)
;;; solucion
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))
;;; alternativa con-acumulador
(define (largo l)
  (let contar ((resto l) (cuenta 0))
    (if (null? resto)
        cuenta
        (contar (cdr resto) (+ cuenta 1)))))
;;; pruebas
(probar "(largo '())" (largo '()) 0)
(probar "(largo '(a))" (largo '(a)) 1)
(probar "(largo '(a b c))" (largo '(a b c)) 3)
(probar "(largo '((a b) (c d) e))" (largo '((a b) (c d) e)) 3)
(probar "(largo '(() ()))" (largo '(() ())) 2)
(probar "(largo (list 1 2 3 4 5 6 7 8 9 10))" (largo (list 1 2 3 4 5 6 7 8 9 10)) 10)
