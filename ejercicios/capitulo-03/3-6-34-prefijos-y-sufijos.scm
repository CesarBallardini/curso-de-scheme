; fuentes: UVA-TB-2, HtDP2e-ej-190
;;; propuesto
; sufijos: todos los sufijos de l, del más largo (l) al más corto (la
; vacía).
; prefijos: todos los prefijos de l, del más corto (la vacía) al más largo.
; antepuesto-a-cada-una (3-3-08) ya está escrita.
; (sufijos '(a b c)) ; ⇒ ((a b c) (b c) (c) ())
; (prefijos '(a b c)) ; ⇒ (() (a) (a b) (a b c))

; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x ll)
  (if (null? ll)
      '()
      (cons (cons x (car ll)) (antepuesto-a-cada-una x (cdr ll)))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (sufijos l)
  ...)

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (prefijos l)
  ...)
;;; solucion
; firma: a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (antepuesto-a-cada-una x ll)
  (if (null? ll)
      '()
      (cons (cons x (car ll)) (antepuesto-a-cada-una x (cdr ll)))))

; Los sufijos de l son l misma y los sufijos de su cdr.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (sufijos l)
  (if (null? l)
      (list '())
      (cons l (sufijos (cdr l)))))

; Los prefijos de l son la vacía y los prefijos del cdr, cada uno con el
; car adelante.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (prefijos l)
  (if (null? l)
      (list '())
      (cons '() (antepuesto-a-cada-una (car l) (prefijos (cdr l))))))
;;; pruebas
(probar "sufijos" (sufijos '(a b c)) '((a b c) (b c) (c) ()))
(probar "sufijos de la vacía" (sufijos '()) '(()))
(probar "sufijos de uno" (sufijos '(x)) '((x) ()))
(probar "prefijos" (prefijos '(a b c)) '(() (a) (a b) (a b c)))
(probar "prefijos de la vacía" (prefijos '()) '(()))
(probar "prefijos de uno" (prefijos '(x)) '(() (x)))
(probar "cuántos" (length (prefijos '(1 2 3 4 5))) 6)
