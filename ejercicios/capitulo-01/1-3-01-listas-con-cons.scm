; fuentes: FRSF-carcdr-ej1, PY-fa22-disc10.build-list, 6090-HW4-3
;;; propuesto
; La lista (el mate amargo) se arma con
;    (cons a (cons b (cons c '())))
(define a 'el)
(define b 'mate)
(define c 'amargo)

; Parte A. Armar cada lista solo con cons, a, b, c y '().
; lista-1: (el (mate amargo))
(define lista-1 ...)
; lista-2: ((el) mate (amargo))
(define lista-2 ...)
; lista-3: ((el mate) (amargo))
(define lista-3 ...)
; lista-4: (((el mate amargo)))
(define lista-4 ...)

; Parte B. Armar lista-2 otra vez: con list, a, b y c, y como dato citado.
(define lista-2-con-list ...)
(define lista-2-citada ...)
;;; solucion
(define a 'el)
(define b 'mate)
(define c 'amargo)

(define lista-1 (cons a (cons (cons b (cons c '())) '())))
(define lista-2 (cons (cons a '()) (cons b (cons (cons c '()) '()))))
(define lista-3 (cons (cons a (cons b '())) (cons (cons c '()) '())))
(define lista-4 (cons (cons (cons a (cons b (cons c '()))) '()) '()))

(define lista-2-con-list (list (list a) b (list c)))
(define lista-2-citada '((el) mate (amargo)))
;;; pruebas
(probar "A: lista-1 es (a (b c)) con los a, b y c del bloque" (equal? lista-1 (list a (list b c))) #t)
(probar "A: lista-2 es ((a) b (c)) con los a, b y c del bloque" (equal? lista-2 (list (list a) b (list c))) #t)
(probar "A: lista-3 es ((a b) (c)) con los a, b y c del bloque" (equal? lista-3 (list (list a b) (list c))) #t)
(probar "A: lista-4 es (((a b c))) con los a, b y c del bloque" (equal? lista-4 (list (list (list a b c)))) #t)
(probar "B: lista-2-con-list es ((a) b (c)) con los a, b y c del bloque" (equal? lista-2-con-list (list (list a) b (list c))) #t)
(probar "B: lista-2-citada es la lista ((el) mate (amargo))" (equal? lista-2-citada (list (list 'el) 'mate (list 'amargo))) #t)
