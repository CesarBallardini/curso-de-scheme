; fuentes: CS3-fa91-mt1-P1, CS3-sp92-mt1-P1a, CS3-sp92-mt1-P1b, CS3-sp92-mt1-P1c, CS3-sp97-mt1-P2a, CS3-sp97-mt1-P2b
;;; propuesto
; A cada sucesión de palabras agregarle solo paréntesis y comillas, sin
; agregar, quitar ni cambiar de lugar ninguna palabra, para obtener la
; lista pedida. La lista vacía se escribe '().

; Lista A: (enero (febrero marzo) abril)
;    list enero febrero marzo abril
(define a-con-list ...)
;    cons enero cons febrero marzo cons abril ()
(define a-con-cons ...)
;    append enero febrero marzo abril
(define a-con-append ...)

; Lista B: ((mayo) junio)
;    list mayo junio
(define b-con-list ...)
;    cons mayo junio
(define b-con-cons ...)
;    append mayo junio
(define b-con-append ...)
;;; solucion
(define a-con-list (list 'enero '(febrero marzo) 'abril))
(define a-con-cons (cons 'enero (cons '(febrero marzo) (cons 'abril '()))))
(define a-con-append (append '(enero) '((febrero marzo)) '(abril)))

(define b-con-list (list '(mayo) 'junio))
(define b-con-cons (cons '(mayo) '(junio)))
(define b-con-append (append '((mayo)) '(junio)))
;;; alternativa menos-argumentos
(define a-con-list (list 'enero '(febrero marzo) 'abril))
(define a-con-cons (cons 'enero (cons '(febrero marzo) (cons 'abril '()))))
(define a-con-append (append '(enero (febrero marzo)) '(abril)))

(define b-con-list (list '(mayo) 'junio))
(define b-con-cons (cons '(mayo) '(junio)))
(define b-con-append (append '((mayo) junio)))
;;; pruebas
(probar "A con list" (equal? a-con-list (list 'enero (list 'febrero 'marzo) 'abril)) #t)
(probar "A con cons" (equal? a-con-cons (list 'enero (list 'febrero 'marzo) 'abril)) #t)
(probar "A con append" (equal? a-con-append (list 'enero (list 'febrero 'marzo) 'abril)) #t)
(probar "B con list" (equal? b-con-list (list (list 'mayo) 'junio)) #t)
(probar "B con cons" (equal? b-con-cons (list (list 'mayo) 'junio)) #t)
(probar "B con append" (equal? b-con-append (list (list 'mayo) 'junio)) #t)
