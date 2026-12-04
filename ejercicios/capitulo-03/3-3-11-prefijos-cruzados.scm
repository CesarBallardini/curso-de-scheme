; fuentes: USM-T4-6
;;; propuesto
; prefijos-cruzados: la lista de dos listas que resulta de intercambiar los
; primeros n elementos de a y de b. primeros, sin-los-primeros y concatenada
; ya están escritas.
; (prefijos-cruzados '(1 2 3 4 5) '(a b c d) 2) ; ⇒ ((a b 3 4 5) (1 2 c d))

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) (lista-de a) numero -> (lista-de (lista-de a))
(define (prefijos-cruzados a b n)
  ...)
;;; solucion
; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: (lista-de a) (lista-de a) numero -> (lista-de (lista-de a))
(define (prefijos-cruzados a b n)
  (list (concatenada (primeros n b) (sin-los-primeros n a))
        (concatenada (primeros n a) (sin-los-primeros n b))))
;;; pruebas
(probar "dos de cada una"
        (prefijos-cruzados '(1 2 3 4 5) '(a b c d) 2)
        '((a b 3 4 5) (1 2 c d)))
(probar "con cero no cambia nada"
        (prefijos-cruzados '(1 2) '(a b) 0)
        '((1 2) (a b)))
(probar "con el largo de las dos se intercambian enteras"
        (prefijos-cruzados '(1 2) '(a b) 2)
        '((a b) (1 2)))
(probar "una lista más corta que n"
        (prefijos-cruzados '(1) '(a b c d) 3)
        '((a b c) (1 d)))
(probar "cruzar dos veces devuelve las originales"
        (let ((una-vez (prefijos-cruzados '(1 2 3) '(a b c d) 2)))
          (prefijos-cruzados (car una-vez) (car (cdr una-vez)) 2))
        '((1 2 3) (a b c d)))
