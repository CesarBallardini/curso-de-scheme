; fuentes: 61A-MT1-1.P6a, 61A-MT1-1.P6b, HtDP2e-ej-292, CS3-sp94-f-P4, CS2500-S23-HW9-7, DP-6.1-6
;;; propuesto
; menor? es un orden estricto, como < o string<?: (menor? x y) dice si
; x va antes que y. Dos elementos están empatados si ninguno va antes
; que el otro, y una lista ordenada puede tenerlos juntos.
; A. ordenada-segun?: si l está ordenada según menor?, es decir, si
;    ningún elemento va antes que el que lo precede.
; B. verificador-de-orden: recibe menor? y devuelve el predicado de un
;    argumento «la lista está ordenada según menor?».
; C. consecutivos-cumplen?: si cada par de vecinos x, y de l (x justo
;    antes que y) cumple (rel x y).
; D. todos-entre?: si cada elemento de l está entre bajo y alto, los dos
;    incluidos, según menor?: ninguno va antes que bajo ni después de
;    alto.
; (ordenada-segun? < '(1 3 3 8))                ; ⇒ #t
; ((verificador-de-orden string<?) '("sol" "luna")) ; ⇒ #f
; (consecutivos-cumplen? (lambda (x y) (= y (+ x 1))) '(4 5 6)) ; ⇒ #t
; (todos-entre? string<? "c" "m" '("casa" "luz" "foca")) ; ⇒ #t

; firma: (a a -> booleano) (lista-de a) -> booleano
(define (ordenada-segun? menor? l)
  ...)

; firma: (a a -> booleano) -> ((lista-de a) -> booleano)
(define (verificador-de-orden menor?)
  ...)

; firma: (a a -> booleano) (lista-de a) -> booleano
(define (consecutivos-cumplen? rel l)
  ...)

; firma: (a a -> booleano) a a (lista-de a) -> booleano
(define (todos-entre? menor? bajo alto l)
  ...)
;;; solucion
; Una lista de cero o un elemento está ordenada. Si tiene dos o más, el
; segundo no tiene que ir antes que el primero, y el resto, desde el
; segundo, tiene que estar ordenado.
; firma: (a a -> booleano) (lista-de a) -> booleano
(define (ordenada-segun? menor? l)
  (cond ((null? l) #t)
        ((null? (cdr l)) #t)
        ((menor? (cadr l) (car l)) #f)
        (else (ordenada-segun? menor? (cdr l)))))

; La fábrica no recorre nada: devuelve una lambda que espera la lista y
; recuerda menor?.
; firma: (a a -> booleano) -> ((lista-de a) -> booleano)
(define (verificador-de-orden menor?)
  (lambda (l) (ordenada-segun? menor? l)))

; La misma forma que ordenada-segun?, con la pregunta al derecho: cada
; par de vecinos tiene que cumplir rel.
; firma: (a a -> booleano) (lista-de a) -> booleano
(define (consecutivos-cumplen? rel l)
  (cond ((null? l) #t)
        ((null? (cdr l)) #t)
        ((rel (car l) (cadr l)) (consecutivos-cumplen? rel (cdr l)))
        (else #f)))

; x está entre bajo y alto si no va antes que bajo y alto no va antes
; que x.
; firma: (a a -> booleano) a a (lista-de a) -> booleano
(define (todos-entre? menor? bajo alto l)
  (cond ((null? l) #t)
        ((menor? (car l) bajo) #f)
        ((menor? alto (car l)) #f)
        (else (todos-entre? menor? bajo alto (cdr l)))))
;;; alternativa con-consecutivos
; Estar ordenada es un caso de consecutivos-cumplen?: cada par de
; vecinos x, y cumple «y no va antes que x».
; firma: (a a -> booleano) (lista-de a) -> booleano
(define (consecutivos-cumplen? rel l)
  (or (null? l)
      (null? (cdr l))
      (and (rel (car l) (cadr l))
           (consecutivos-cumplen? rel (cdr l)))))

; firma: (a a -> booleano) (lista-de a) -> booleano
(define (ordenada-segun? menor? l)
  (consecutivos-cumplen? (lambda (x y) (not (menor? y x))) l))

; firma: (a a -> booleano) -> ((lista-de a) -> booleano)
(define (verificador-de-orden menor?)
  (lambda (l) (ordenada-segun? menor? l)))

; x está entre bajo y alto si la lista (bajo x alto) está ordenada.
; firma: (a a -> booleano) a a (lista-de a) -> booleano
(define (todos-entre? menor? bajo alto l)
  (or (null? l)
      (and (ordenada-segun? menor? (list bajo (car l) alto))
           (todos-entre? menor? bajo alto (cdr l)))))
;;; alternativa con-map
; Los pares de vecinos son los elementos de l sin el último, apareados
; con los de (cdr l): map de dos listas del mismo largo aplica rel a
; cada par, y ninguna respuesta tiene que ser #f.
; firma: (lista-no-vacia-de a) -> (lista-de a)
(define (sin-el-ultimo l)
  (reverse (cdr (reverse l))))

; firma: (a a -> booleano) (lista-de a) -> booleano
(define (consecutivos-cumplen? rel l)
  (or (null? l)
      (not (member #f (map rel (sin-el-ultimo l) (cdr l))))))

; firma: (a a -> booleano) (lista-de a) -> booleano
(define (ordenada-segun? menor? l)
  (consecutivos-cumplen? (lambda (x y) (not (menor? y x))) l))

; firma: (a a -> booleano) -> ((lista-de a) -> booleano)
(define (verificador-de-orden menor?)
  (lambda (l) (ordenada-segun? menor? l)))

; firma: (a a -> booleano) a a (lista-de a) -> booleano
(define (todos-entre? menor? bajo alto l)
  (not (member #f (map (lambda (x) (and (not (menor? x bajo))
                                         (not (menor? alto x))))
                       l))))
;;; pruebas
(probar "A: con un empate" (ordenada-segun? < '(1 3 3 8)) #t)
(probar "A: desordenada en el medio" (ordenada-segun? < '(1 3 2 8)) #f)
(probar "A: desordenada al final" (ordenada-segun? < '(1 2 3 0)) #f)
(probar "A: de mayor a menor" (ordenada-segun? > '(9 4 4 0)) #t)
(probar "A: cadenas" (ordenada-segun? string<? '("ana" "eva" "luz")) #t)
(probar "A: cadenas desordenadas" (ordenada-segun? string<? '("ana" "luz" "eva")) #f)
(probar "A: pares por su cdr"
        (ordenada-segun? (lambda (p q) (< (cdr p) (cdr q))) '((c . 1) (a . 5) (b . 5)))
        #t)
(probar "A: la lista vacía" (ordenada-segun? < '()) #t)
(probar "A: un solo elemento" (ordenada-segun? < '(7)) #t)
(probar "A: lo que da sort está ordenado"
        (ordenada-segun? string<? (sort '("pera" "kiwi" "uva" "kiwi") string<?))
        #t)
(probar "B: aplicado a una lista" ((verificador-de-orden <) '(2 5 7)) #t)
(probar "B: otro comparador, la misma lista" ((verificador-de-orden >) '(2 5 7)) #f)
(probar "B: cadenas" ((verificador-de-orden string<?) '("sol" "luna")) #f)
(probar "B: dentro de map"
        (map (verificador-de-orden <) '((1 2) (2 1) () (5)))
        '(#t #f #t #t))
(probar "B: dos verificadores a la vez"
        (let ((f (verificador-de-orden <)) (g (verificador-de-orden >)))
          (list (f '(1 2)) (g '(1 2)) (f '(3 1)) (g '(3 1))))
        '(#t #f #f #t))
(probar "C: cada uno es el siguiente del anterior"
        (consecutivos-cumplen? (lambda (x y) (= y (+ x 1))) '(4 5 6))
        #t)
(probar "C: un salto" (consecutivos-cumplen? (lambda (x y) (= y (+ x 1))) '(4 5 7)) #f)
(probar "C: <= admite iguales" (consecutivos-cumplen? <= '(1 1 2)) #t)
(probar "C: < no" (consecutivos-cumplen? < '(1 1 2)) #f)
(probar "C: sin dos iguales seguidos"
        (consecutivos-cumplen? (lambda (x y) (not (equal? x y))) '(a b a b))
        #t)
(probar "C: un elemento: rel no se aplica" (consecutivos-cumplen? (lambda (x y) (car x)) '(7)) #t)
(probar "C: la lista vacía" (consecutivos-cumplen? < '()) #t)
(probar "D: cadenas" (todos-entre? string<? "c" "m" '("casa" "luz" "foca")) #t)
(probar "D: mate va después de m" (todos-entre? string<? "c" "m" '("casa" "mate" "foca")) #f)
(probar "D: los extremos están incluidos" (todos-entre? < 1 10 '(1 10 5)) #t)
(probar "D: uno debajo" (todos-entre? < 1 10 '(5 0)) #f)
(probar "D: con > el bajo es el mayor" (todos-entre? > 10 1 '(3 7)) #t)
(probar "D: listas por su largo"
        (todos-entre? (lambda (a b) (< (length a) (length b))) '(x) '(x y) '((1) (2 3) (4)))
        #t)
(probar "D: la lista vacía" (todos-entre? < 1 2 '()) #t)
(probar-error "A: un número con una cadena" (ordenada-segun? < '(1 "dos")))
