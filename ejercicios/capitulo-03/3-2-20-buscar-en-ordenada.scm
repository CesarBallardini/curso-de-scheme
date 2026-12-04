; fuentes: HtDP2e-ej-189, L13-ej7, CS017-F17-HW4-2
;;; propuesto
; pertenece-ordenada?: si el número x está en l, una lista de números en
; orden creciente. La búsqueda se detiene apenas encuentra un elemento mayor
; que x: los que siguen son todavía más grandes.
; (pertenece-ordenada? 7 '(2 5 7 11)) ; ⇒ #t
; (pertenece-ordenada? 6 '(2 5 7 11)) ; ⇒ #f, sin mirar el 11

; firma: numero (lista-de numero) -> booleano
(define (pertenece-ordenada? x l)
  ...)
;;; solucion
; firma: numero (lista-de numero) -> booleano
(define (pertenece-ordenada? x l)
  (cond ((null? l) #f)
        ((= (car l) x) #t)
        ((> (car l) x) #f)
        (else (pertenece-ordenada? x (cdr l)))))
;;; pruebas
(probar "está" (pertenece-ordenada? 7 '(2 5 7 11)) #t)
(probar "no está, entre dos" (pertenece-ordenada? 6 '(2 5 7 11)) #f)
(probar "el primero" (pertenece-ordenada? 2 '(2 5 7 11)) #t)
(probar "el último" (pertenece-ordenada? 11 '(2 5 7 11)) #t)
(probar "más chico que todos" (pertenece-ordenada? 1 '(2 5 7 11)) #f)
(probar "más grande que todos" (pertenece-ordenada? 20 '(2 5 7 11)) #f)
(probar "la vacía" (pertenece-ordenada? 3 '()) #f)
(probar "se detiene al pasar el valor: lo que sigue a 9 ni se mira"
        (pertenece-ordenada? 6 (cons 2 (cons 9 'fin)))
        #f)
