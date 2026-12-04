; fuentes: CS3-fa02-f-P1b, CS3-fa02-f-P1c
;;; propuesto
; Escribir dos listas citadas.
; lista-1: una lista para la que (cdadr lista-1) vale ().
(define lista-1 ...)
; lista-2: una lista para la que (cdadr lista-2) vale el símbolo fin.
(define lista-2 ...)
;;; solucion
(define lista-1 '(a (b)))
(define lista-2 '(a (b . fin)))
;;; alternativa mas-elementos
(define lista-1 '(1 (2) 3 4))
(define lista-2 '((1 2) (3 . fin) 4))
;;; pruebas
(probar "lista-1 es una lista" (list? lista-1) #t)
(probar "(cdadr lista-1) es la lista vacía" (null? (cdadr lista-1)) #t)
(probar "lista-2 es una lista" (list? lista-2) #t)
(probar "(cdadr lista-2) es el símbolo fin" (eq? (cdadr lista-2) 'fin) #t)
