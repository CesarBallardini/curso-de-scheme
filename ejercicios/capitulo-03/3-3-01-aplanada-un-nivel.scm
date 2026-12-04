; fuentes: NAV-9.13, ML-3.36, MIC-ej-concatenar
;;; propuesto
; aplanada-un-nivel: la concatenación de todas las listas de la lista ll, en
; orden. concatenada, de la sección, ya está escrita.
; (aplanada-un-nivel '((a b) (c) () (d e))) ; ⇒ (a b c d e)
; (aplanada-un-nivel '()) ; ⇒ ()

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de (lista-de a)) -> (lista-de a)
(define (aplanada-un-nivel ll)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de (lista-de a)) -> (lista-de a)
(define (aplanada-un-nivel ll)
  (if (null? ll)
      '()
      (concatenada (car ll) (aplanada-un-nivel (cdr ll)))))
;;; alternativa con-apply
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; append, de R5RS, recibe cualquier cantidad de listas, y apply, de la
; sección 1.5, se las pasa todas de una vez.
; firma: (lista-de (lista-de a)) -> (lista-de a)
(define (aplanada-un-nivel ll)
  (apply append ll))
;;; pruebas
(probar "cuatro listas, una vacía"
        (aplanada-un-nivel '((a b) (c) () (d e)))
        '(a b c d e))
(probar "ninguna lista" (aplanada-un-nivel '()) '())
(probar "una sola lista, vacía" (aplanada-un-nivel '(())) '())
(probar "una sola lista" (aplanada-un-nivel '((1 2 3))) '(1 2 3))
(probar "solo un nivel: las listas de adentro quedan"
        (aplanada-un-nivel '((1 (2)) ((3 4))))
        '(1 (2) (3 4)))
(probar "con dos listas es concatenar"
        (aplanada-un-nivel (list '(x y) '(z)))
        (concatenada '(x y) '(z)))
(probar "el largo es la suma de los largos"
        (length (aplanada-un-nivel '((a) (b c) (d e f))))
        6)
