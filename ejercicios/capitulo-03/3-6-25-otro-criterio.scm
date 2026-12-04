; fuentes: NAV-9.1, NAV-9.17, UNAM-P2-E9, UA06-C3-E3
;;; propuesto
; El ordenamiento por inserción de la sección, copiado y cambiado, sin sort.
; de-mayor-a-menor: los números de mayor a menor, repetidos incluidos.
; cadenas-por-largo: las cadenas de la más corta a la más larga; las del
; mismo largo, en el orden en que estaban.
; listas-por-largo: lo mismo, con listas.
; en-orden-alfabetico: las cadenas en orden alfabético, con string<?.
; (de-mayor-a-menor '(3 8 3 1)) ; ⇒ (8 3 3 1)
; (cadenas-por-largo '("pera" "kiwi" "uva")) ; ⇒ ("uva" "pera" "kiwi")
; (en-orden-alfabetico '("pera" "kiwi" "uva")) ; ⇒ ("kiwi" "pera" "uva")

; firma: numero (lista-de numero) -> (lista-de numero)
(define (insertado-en-orden x l)
  (cond ((null? l) (list x))
        ((<= x (car l)) (cons x l))
        (else (cons (car l) (insertado-en-orden x (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-insercion l)
  (if (null? l)
      '()
      (insertado-en-orden (car l) (ordenada-por-insercion (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (de-mayor-a-menor l)
  ...)

; firma: (lista-de cadena) -> (lista-de cadena)
(define (cadenas-por-largo l)
  ...)

; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (listas-por-largo l)
  ...)

; firma: (lista-de cadena) -> (lista-de cadena)
(define (en-orden-alfabetico l)
  ...)
;;; solucion
; firma: numero (lista-de numero) -> (lista-de numero)
(define (insertado-en-orden x l)
  (cond ((null? l) (list x))
        ((<= x (car l)) (cons x l))
        (else (cons (car l) (insertado-en-orden x (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (ordenada-por-insercion l)
  (if (null? l)
      '()
      (insertado-en-orden (car l) (ordenada-por-insercion (cdr l)))))

; Cada ordenamiento cambia solo la pregunta de la inserción.
; firma: numero (lista-de numero) -> (lista-de numero)
(define (insertado-de-mayor-a-menor x l)
  (cond ((null? l) (list x))
        ((>= x (car l)) (cons x l))
        (else (cons (car l) (insertado-de-mayor-a-menor x (cdr l))))))

; firma: (lista-de numero) -> (lista-de numero)
(define (de-mayor-a-menor l)
  (if (null? l)
      '()
      (insertado-de-mayor-a-menor (car l) (de-mayor-a-menor (cdr l)))))

; Con <=, x queda delante de las del mismo largo, que estaban después de
; ella: el orden de las del mismo largo se conserva.
; firma: cadena (lista-de cadena) -> (lista-de cadena)
(define (insertada-por-largo s l)
  (cond ((null? l) (list s))
        ((<= (string-length s) (string-length (car l))) (cons s l))
        (else (cons (car l) (insertada-por-largo s (cdr l))))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (cadenas-por-largo l)
  (if (null? l)
      '()
      (insertada-por-largo (car l) (cadenas-por-largo (cdr l)))))

; firma: (lista-de a) (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (insertada-lista-por-largo x l)
  (cond ((null? l) (list x))
        ((<= (length x) (length (car l))) (cons x l))
        (else (cons (car l) (insertada-lista-por-largo x (cdr l))))))

; firma: (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (listas-por-largo l)
  (if (null? l)
      '()
      (insertada-lista-por-largo (car l) (listas-por-largo (cdr l)))))

; firma: cadena (lista-de cadena) -> (lista-de cadena)
(define (insertada-alfabeticamente s l)
  (cond ((null? l) (list s))
        ((string<? (car l) s) (cons (car l) (insertada-alfabeticamente s (cdr l))))
        (else (cons s l))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (en-orden-alfabetico l)
  (if (null? l)
      '()
      (insertada-alfabeticamente (car l) (en-orden-alfabetico (cdr l)))))
;;; pruebas
(probar "de mayor a menor" (de-mayor-a-menor '(3 8 3 1)) '(8 3 3 1))
(probar "de mayor a menor, la vacía" (de-mayor-a-menor '()) '())
(probar "como sort" (de-mayor-a-menor '(5 1 4 1 5)) (sort '(5 1 4 1 5) >))
(probar "cadenas por largo" (cadenas-por-largo '("pera" "kiwi" "uva")) '("uva" "pera" "kiwi"))
(probar "empates en orden" (cadenas-por-largo '("bb" "a" "cc" "d")) '("a" "d" "bb" "cc"))
(probar "listas por largo" (listas-por-largo '((1 2 3) () (4) (5 6))) '(() (4) (5 6) (1 2 3)))
(probar "alfabético" (en-orden-alfabetico '("pera" "kiwi" "uva")) '("kiwi" "pera" "uva"))
(probar "alfabético con prefijos" (en-orden-alfabetico '("sola" "sol" "sal")) '("sal" "sol" "sola"))
