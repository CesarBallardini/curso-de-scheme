; fuentes: C311-a1-7, CA-7.8
;;; propuesto
; indice: la posición, contando desde 0, de la primera aparición de x en l.
; Precondición: x aparece en l.
; (indice 'c '(a b c d)) ; ⇒ 2

; firma: a (lista-de a) -> numero
(define (indice x l)
  ...)
;;; solucion
; firma: a (lista-de a) -> numero
(define (indice x l)
  (if (equal? (car l) x)
      0
      (+ 1 (indice x (cdr l)))))
;;; alternativa con-let-con-nombre
; firma: a (lista-de a) -> numero
(define (indice x l)
  (let buscar ((resto l) (i 0))
    (if (equal? (car resto) x)
        i
        (buscar (cdr resto) (+ i 1)))))
;;; pruebas
(probar "el tercero" (indice 'c '(a b c d)) 2)
(probar "el primero" (indice 'a '(a b c)) 0)
(probar "el último" (indice 'd '(a b c d)) 3)
(probar "la primera de dos apariciones" (indice 'b '(a b c b)) 1)
(probar "una cadena" (indice "mar" '("sol" "luna" "mar")) 2)
(probar "como list-ref al revés"
        (list-ref '(e f g h) (indice 'g '(e f g h)))
        'g)
