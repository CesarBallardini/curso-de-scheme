; fuentes: ML-3-ej6, 61A-H5.10, FT96-PS5-T, MIC-ej-igualdad-de-listas
;;; propuesto
; iguales?: si dos listas planas, de símbolos y números, tienen los mismos
; elementos en el mismo orden. Sin usar equal?: los elementos se comparan
; con eqv?.
; (iguales? '(a 1 b) '(a 1 b)) ; ⇒ #t
; (iguales? '(a b) '(a b c)) ; ⇒ #f

; firma: (lista-de atomo) (lista-de atomo) -> booleano
(define (iguales? l1 l2)
  ...)
;;; solucion
; Cuatro combinaciones de las dos formas: las dos vacías, solo una vacía,
; y las dos con un primero.
; firma: (lista-de atomo) (lista-de atomo) -> booleano
(define (iguales? l1 l2)
  (cond ((and (null? l1) (null? l2)) #t)
        ((or (null? l1) (null? l2)) #f)
        ((eqv? (car l1) (car l2)) (iguales? (cdr l1) (cdr l2)))
        (else #f)))
;;; alternativa con-and
; Las mismas preguntas en una fórmula booleana: las dos vacías, o las dos
; con un primero, iguales, y restos iguales.
; firma: (lista-de atomo) (lista-de atomo) -> booleano
(define (iguales? l1 l2)
  (or (and (null? l1) (null? l2))
      (and (pair? l1)
           (pair? l2)
           (eqv? (car l1) (car l2))
           (iguales? (cdr l1) (cdr l2)))))
;;; pruebas
(probar "iguales" (iguales? '(a 1 b) '(a 1 b)) #t)
(probar "las dos vacías" (iguales? '() '()) #t)
(probar "la primera más corta" (iguales? '(a b) '(a b c)) #f)
(probar "la segunda más corta" (iguales? '(a b c) '(a b)) #f)
(probar "una vacía" (iguales? '() '(a)) #f)
(probar "distinto el último" (iguales? '(1 2 3) '(1 2 4)) #f)
(probar "el mismo orden" (iguales? '(x y) '(y x)) #f)
(probar "como equal?" (iguales? '(3 mate 4) '(3 mate 4)) (equal? '(3 mate 4) '(3 mate 4)))
