; fuentes: CS3-sp94-mt2-P3, RFSE-ej-maplist
;;; propuesto
; A. mapeo-de-colas: como mapeo, pero f recibe cada cola de l, no cada
;    elemento: l, su cdr, el cdr de ese, y así hasta la última no vacía.
;    Con recursión.
; Con mapeo-de-colas y sin recursión propia:
; B. sumas-de-sufijos: la suma de cada cola de una lista de números.
; C. largos-de-sufijos: el largo de cada cola.
; D. prefijos-de-mayor-a-menor: los prefijos no vacíos de l, del más
;    largo al más corto.
; (mapeo-de-colas length '(a b c))             ; ⇒ (3 2 1)
; (sumas-de-sufijos '(1 2 3 4))                ; ⇒ (10 9 7 4)
; (prefijos-de-mayor-a-menor '(a b c))         ; ⇒ ((a b c) (a b) (a))

; firma: ((lista-no-vacia-de a) -> b) (lista-de a) -> (lista-de b)
(define (mapeo-de-colas f l)
  ...)

; firma: (lista-de numero) -> (lista-de numero)
(define (sumas-de-sufijos l)
  ...)

; firma: (lista-de a) -> (lista-de natural)
(define (largos-de-sufijos l)
  ...)

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (prefijos-de-mayor-a-menor l)
  ...)
;;; solucion
; A. Como mapeo: la vacía da la vacía, y si no, f de toda la lista
; adelante del mapeo de las colas del resto.
; firma: ((lista-no-vacia-de a) -> b) (lista-de a) -> (lista-de b)
(define (mapeo-de-colas f l)
  (if (null? l)
      '()
      (cons (f l) (mapeo-de-colas f (cdr l)))))

; B. Cada cola se suma entera.
; firma: (lista-de numero) -> (lista-de numero)
(define (sumas-de-sufijos l)
  (mapeo-de-colas (lambda (cola) (apply + cola)) l))

; firma: (lista-de a) -> (lista-de natural)
(define (largos-de-sufijos l)
  (mapeo-de-colas length l))

; D. Las colas de la lista al revés son los prefijos al revés.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (prefijos-de-mayor-a-menor l)
  (mapeo-de-colas reverse (reverse l)))
;;; alternativa con-colas
; Primero la lista de las colas no vacías, y después map: lo mismo que
; el map f (init (tails xs)) de Haskell.
; firma: (lista-de a) -> (lista-de (lista-no-vacia-de a))
(define (colas l)
  (if (null? l)
      '()
      (cons l (colas (cdr l)))))

; firma: ((lista-no-vacia-de a) -> b) (lista-de a) -> (lista-de b)
(define (mapeo-de-colas f l)
  (map f (colas l)))

; firma: (lista-de numero) -> (lista-de numero)
(define (sumas-de-sufijos l)
  (mapeo-de-colas (lambda (cola) (apply + cola)) l))

; firma: (lista-de a) -> (lista-de natural)
(define (largos-de-sufijos l)
  (mapeo-de-colas length l))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (prefijos-de-mayor-a-menor l)
  (mapeo-de-colas reverse (reverse l)))
;;; alternativa sin-volver-a-sumar
; Las sumas y los largos de las colas de l salen de los de su cdr: un
; plegado por la derecha suma una vez cada elemento.
; firma: ((lista-no-vacia-de a) -> b) (lista-de a) -> (lista-de b)
(define (mapeo-de-colas f l)
  (if (null? l)
      '()
      (cons (f l) (mapeo-de-colas f (cdr l)))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (sumas-de-sufijos l)
  (plegar-derecha (lambda (x sumas)
                    (if (null? sumas)
                        (list x)
                        (cons (+ x (car sumas)) sumas)))
                  '()
                  l))

; firma: (lista-de a) -> (lista-de natural)
(define (largos-de-sufijos l)
  (plegar-derecha (lambda (x largos)
                    (if (null? largos)
                        (list 1)
                        (cons (+ 1 (car largos)) largos)))
                  '()
                  l))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (prefijos-de-mayor-a-menor l)
  (mapeo-de-colas reverse (reverse l)))
;;; pruebas
(probar "A: los largos" (mapeo-de-colas length '(a b c)) '(3 2 1))
(probar "A: las colas mismas"
        (mapeo-de-colas (lambda (cola) cola) '(1 2 3))
        '((1 2 3) (2 3) (3)))
(probar "A: car devuelve los elementos" (mapeo-de-colas car '(x y z)) '(x y z))
(probar "A: la vacía" (mapeo-de-colas length '()) '())
(probar "A: el máximo de cada cola"
        (mapeo-de-colas (lambda (cola) (apply max cola)) '(3 1 4 1 5 2))
        '(5 5 5 5 5 2))
(probar "A: cdr llega a la vacía" (mapeo-de-colas cdr '(1 2)) '((2) ()))
(probar "A: ¿el primero es el menor de su cola?"
        (mapeo-de-colas (lambda (cola) (= (car cola) (apply min cola))) '(2 5 3 4))
        '(#t #f #t #t))
(probar "B: sumas" (sumas-de-sufijos '(1 2 3 4)) '(10 9 7 4))
(probar "B: con negativos" (sumas-de-sufijos '(5 -2 7)) '(10 5 7))
(probar "B: uno solo" (sumas-de-sufijos '(8)) '(8))
(probar "B: la vacía" (sumas-de-sufijos '()) '())
(probar "C: largos" (largos-de-sufijos '(sol luna mar estrella)) '(4 3 2 1))
(probar "C: la vacía" (largos-de-sufijos '()) '())
(probar "D: prefijos" (prefijos-de-mayor-a-menor '(a b c)) '((a b c) (a b) (a)))
(probar "D: uno solo" (prefijos-de-mayor-a-menor '(x)) '((x)))
(probar "D: la vacía" (prefijos-de-mayor-a-menor '()) '())
(probar "D: con números" (prefijos-de-mayor-a-menor '(1 2)) '((1 2) (1)))
(probar-error "A: f falla en una cola" (mapeo-de-colas (lambda (cola) (+ 1 cola)) '(1 2)))
