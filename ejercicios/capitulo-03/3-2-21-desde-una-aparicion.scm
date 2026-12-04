; fuentes: CS3-su98-mt1-P5, MIC-9.4
;;; propuesto
; tramo-desde: la lista que empieza en la primera aparición de x en l y
; sigue con los k elementos que vienen después (menos, si la lista se acaba
; antes). Si x no está, la vacía. primeros, del ejercicio 3-2-08, ya está
; escrita; usarla junto con member.
; (tramo-desde 'c 2 '(a b c d e f)) ; ⇒ (c d e)
; (tramo-desde 'e 3 '(a b c d e f)) ; ⇒ (e f)

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: a numero (lista-de a) -> (lista-de a)
(define (tramo-desde x k l)
  ...)
;;; solucion
; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: a numero (lista-de a) -> (lista-de a)
(define (tramo-desde x k l)
  (let ((desde-x (member x l)))
    (if desde-x
        (primeros (+ k 1) desde-x)
        '())))
;;; alternativa recursiva
; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: a numero (lista-de a) -> (lista-de a)
(define (tramo-desde x k l)
  (cond ((null? l) '())
        ((equal? (car l) x) (primeros (+ k 1) l))
        (else (tramo-desde x k (cdr l)))))
;;; pruebas
(probar "en el medio" (tramo-desde 'c 2 '(a b c d e f)) '(c d e))
(probar "la lista se acaba antes" (tramo-desde 'e 3 '(a b c d e f)) '(e f))
(probar "k igual a 0" (tramo-desde 'b 0 '(a b c)) '(b))
(probar "x no está" (tramo-desde 'z 2 '(a b c)) '())
(probar "desde la primera aparición" (tramo-desde 'a 1 '(b a c a d)) '(a c))
(probar "desde el principio" (tramo-desde 1 2 '(1 2 3 4)) '(1 2 3))
