; fuentes: ML-3.31
;;; propuesto
; injertada: la lista l con cada aparición de viejo reemplazada por los
; elementos de la lista nueva, injertados en su lugar.
; (injertada '(1 2) 'b '(a b c b)) ; ⇒ (a 1 2 c 1 2)
; (injertada '() 'b '(a b c)) ; ⇒ (a c)

; firma: (lista-de a) a (lista-de a) -> (lista-de a)
(define (injertada nueva viejo l)
  ...)
;;; solucion
; firma: (lista-de a) a (lista-de a) -> (lista-de a)
(define (injertada nueva viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo)
         (append nueva (injertada nueva viejo (cdr l))))
        (else (cons (car l) (injertada nueva viejo (cdr l))))))
;;; pruebas
(probar "dos apariciones" (injertada '(1 2) 'b '(a b c b)) '(a 1 2 c 1 2))
(probar "injertar la vacía es quitar" (injertada '() 'b '(a b c)) '(a c))
(probar "injertar una de uno es reemplazar" (injertada '(z) 'b '(a b c b)) '(a z c z))
(probar "no aparece" (injertada '(1 2) 'x '(a b)) '(a b))
(probar "la vacía" (injertada '(1 2) 'x '()) '())
(probar "una lista como viejo" (injertada '(x y) '(1) '(a (1) b)) '(a x y b))
