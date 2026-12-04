; fuentes: ML-3.67, MIC-6.3.i, MIC-9.3.iv-v, MIC-10.3
;;; propuesto
; mezcla-de-todas: una sola lista ordenada con los elementos de todas las
; listas ordenadas de ll.
; mezcla, de la sección, ya está escrita.
; (mezcla-de-todas '((3 8) (1 9) (2 4 6))) ; ⇒ (1 2 3 4 6 8 9)

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (mezcla a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((<= (car a) (car b)) (cons (car a) (mezcla (cdr a) b)))
        (else (cons (car b) (mezcla a (cdr b))))))

; firma: (lista-de (lista-de numero)) -> (lista-de numero)
(define (mezcla-de-todas ll)
  ...)
;;; solucion
; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (mezcla a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((<= (car a) (car b)) (cons (car a) (mezcla (cdr a) b)))
        (else (cons (car b) (mezcla a (cdr b))))))

; El molde «acumular» de la sección 3.4, con mezcla como operación y la
; vacía como neutro: mezclar con la vacía no cambia nada.
; firma: (lista-de (lista-de numero)) -> (lista-de numero)
(define (mezcla-de-todas ll)
  (if (null? ll)
      '()
      (mezcla (car ll) (mezcla-de-todas (cdr ll)))))
;;; pruebas
(probar "tres listas" (mezcla-de-todas '((3 8) (1 9) (2 4 6))) '(1 2 3 4 6 8 9))
(probar "ninguna" (mezcla-de-todas '()) '())
(probar "una" (mezcla-de-todas '((1 5))) '(1 5))
(probar "con vacías" (mezcla-de-todas '(() (2) ())) '(2))
(probar "repetidos" (mezcla-de-todas '((1 2) (1 2) (2))) '(1 1 2 2 2))
