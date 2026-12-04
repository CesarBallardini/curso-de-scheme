; fuentes: L99-P21, UA-P04-E2a, DP-5.2-15
;;; propuesto
; insertado-en: la lista l con x insertado de modo que quede en la posición
; k, contando desde 1. Precondición: 1 <= k <= (length l) + 1; con k igual al
; largo más uno, x queda al final.
; insertado-en-indice: lo mismo, contando desde 0: con 0, x queda adelante.
; (insertado-en 'mi '(do re fa) 3) ; ⇒ (do re mi fa)
; (insertado-en-indice 'mi '(do re fa) 2) ; ⇒ (do re mi fa)

; firma: a (lista-de a) numero -> (lista-de a)
(define (insertado-en x l k)
  ...)

; firma: a (lista-de a) numero -> (lista-de a)
(define (insertado-en-indice x l i)
  ...)
;;; solucion
; firma: a (lista-de a) numero -> (lista-de a)
(define (insertado-en x l k)
  (if (= k 1)
      (cons x l)
      (cons (car l) (insertado-en x (cdr l) (- k 1)))))

; firma: a (lista-de a) numero -> (lista-de a)
(define (insertado-en-indice x l i)
  (if (= i 0)
      (cons x l)
      (cons (car l) (insertado-en-indice x (cdr l) (- i 1)))))
;;; alternativa una-con-la-otra
; firma: a (lista-de a) numero -> (lista-de a)
(define (insertado-en-indice x l i)
  (if (= i 0)
      (cons x l)
      (cons (car l) (insertado-en-indice x (cdr l) (- i 1)))))

; firma: a (lista-de a) numero -> (lista-de a)
(define (insertado-en x l k)
  (insertado-en-indice x l (- k 1)))
;;; pruebas
(probar "desde 1: en el medio" (insertado-en 'mi '(do re fa) 3) '(do re mi fa))
(probar "desde 1: adelante" (insertado-en 'si '(do re) 1) '(si do re))
(probar "desde 1: al final" (insertado-en 'mi '(do re) 3) '(do re mi))
(probar "desde 1: en la vacía" (insertado-en 'do '() 1) '(do))
(probar "desde 1: una lista como elemento" (insertado-en '(1) '(0 2) 2) '(0 (1) 2))
(probar "desde 0: en el medio" (insertado-en-indice 'mi '(do re fa) 2) '(do re mi fa))
(probar "desde 0: adelante" (insertado-en-indice 'si '(do re) 0) '(si do re))
(probar "desde 0: al final" (insertado-en-indice 'mi '(do re) 2) '(do re mi))
(probar "desde 0: en la vacía" (insertado-en-indice 'do '() 0) '(do))
