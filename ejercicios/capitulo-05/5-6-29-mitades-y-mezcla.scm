; fuentes: ML-6.85, PY-mb-proj.sort-lists, MIC-6.3.ii
;;; propuesto
; Sin recursión, salvo en C:
; A. mitades-alternadas: el par cuyo car es la lista de los elementos de
;    las posiciones impares de l (el primero, el tercero…) y cuyo cdr,
;    la de los de las posiciones pares, cada una en el orden de l. Con
;    un solo plegar-derecha.
; B. partida-al-medio: el par cuyo car son los primeros (quotient n 2)
;    elementos de l, donde n es el largo de l, y cuyo cdr es el resto.
;    Con primeros y sin-los-primeros.
; C. ordenada-por-mezcla-alternada: l ordenada según menor?, por mezcla:
;    se parte con mitades-alternadas, se ordena cada mitad y se mezclan
;    con mezcla-segun. Entre elementos que empatan, el orden no se pide.
; D. mezcla-de-todas: una lista de listas ordenadas según menor?, hecha
;    una sola lista ordenada, con un plegado.
; (mitades-alternadas '(5 2 8 1 9 3))   ; ⇒ ((5 8 9) 2 1 3)
; (partida-al-medio '(2 3 1 7 3 6))     ; ⇒ ((2 3 1) 7 3 6)
; (mezcla-de-todas < '((1 5 9) (2 3) () (4 8))) ; ⇒ (1 2 3 4 5 8 9)

; De la sección 5.6.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; Del ejemplo 5-3-ordenar-con-comparador: mezcla-segun, primeros y
; sin-los-primeros.
; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (mezcla-segun menor? a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((menor? (car b) (car a))
         (cons (car b) (mezcla-segun menor? a (cdr b))))
        (else (cons (car a) (mezcla-segun menor? (cdr a) b)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) -> (par-de (lista-de a) (lista-de a))
(define (mitades-alternadas l)
  ...)

; firma: (lista-de a) -> (par-de (lista-de a) (lista-de a))
(define (partida-al-medio l)
  ...)

; firma: (a a -> booleano) (lista-de a) -> (lista-de a)
(define (ordenada-por-mezcla-alternada menor? l)
  ...)

; firma: (a a -> booleano) (lista-de (lista-de a)) -> (lista-de a)
(define (mezcla-de-todas menor? listas)
  ...)
;;; solucion
; De la sección 5.6.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (mezcla-segun menor? a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((menor? (car b) (car a))
         (cons (car b) (mezcla-segun menor? a (cdr b))))
        (else (cons (car a) (mezcla-segun menor? (cdr a) b)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; Las mitades del resto están al revés para x: lo que era impar en el
; resto es par en l. x va delante de las pares del resto, que pasan a
; ser las impares, y las impares del resto pasan a ser las pares.
; firma: (lista-de a) -> (par-de (lista-de a) (lista-de a))
(define (mitades-alternadas l)
  (plegar-derecha (lambda (x mitades)
                    (cons (cons x (cdr mitades)) (car mitades)))
                  (cons '() '())
                  l))

; firma: (lista-de a) -> (par-de (lista-de a) (lista-de a))
(define (partida-al-medio l)
  (let ((n (quotient (length l) 2)))
    (cons (primeros n l) (sin-los-primeros n l))))

; Cero o un elemento ya están ordenados; si no, cada mitad se ordena y
; las dos se mezclan.
; firma: (a a -> booleano) (lista-de a) -> (lista-de a)
(define (ordenada-por-mezcla-alternada menor? l)
  (if (or (null? l) (null? (cdr l)))
      l
      (let ((mitades (mitades-alternadas l)))
        (mezcla-segun menor?
                      (ordenada-por-mezcla-alternada menor? (car mitades))
                      (ordenada-por-mezcla-alternada menor? (cdr mitades))))))

; Cada lista se mezcla con la mezcla del resto; la de ninguna lista es
; la vacía, el neutro de la mezcla.
; firma: (a a -> booleano) (lista-de (lista-de a)) -> (lista-de a)
(define (mezcla-de-todas menor? listas)
  (plegar-derecha (lambda (lista mezcladas) (mezcla-segun menor? lista mezcladas))
                  '()
                  listas))
;;; alternativa con-mezcla-de-todas
; De la sección 5.6.
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a a -> booleano) (lista-de a) (lista-de a) -> (lista-de a)
(define (mezcla-segun menor? a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((menor? (car b) (car a))
         (cons (car b) (mezcla-segun menor? a (cdr b))))
        (else (cons (car a) (mezcla-segun menor? (cdr a) b)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: natural (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) -> (par-de (lista-de a) (lista-de a))
(define (mitades-alternadas l)
  (plegar-derecha (lambda (x mitades)
                    (cons (cons x (cdr mitades)) (car mitades)))
                  (cons '() '())
                  l))

; firma: (lista-de a) -> (par-de (lista-de a) (lista-de a))
(define (partida-al-medio l)
  (let ((n (quotient (length l) 2)))
    (cons (primeros n l) (sin-los-primeros n l))))

; firma: (a a -> booleano) (lista-de (lista-de a)) -> (lista-de a)
(define (mezcla-de-todas menor? listas)
  (plegar-derecha (lambda (lista mezcladas) (mezcla-segun menor? lista mezcladas))
                  '()
                  listas))

; Cada elemento solo es una lista ordenada: ordenar es mezclar todas
; esas listas de un elemento. Cada mezcla inserta un elemento en lo ya
; ordenado: es el ordenamiento por inserción de la sección 3.6.
; firma: (a a -> booleano) (lista-de a) -> (lista-de a)
(define (ordenada-por-mezcla-alternada menor? l)
  (mezcla-de-todas menor? (map list l)))
;;; pruebas
(probar "A: el ejemplo" (mitades-alternadas '(5 2 8 1 9 3)) (cons '(5 8 9) '(2 1 3)))
(probar "A: largo impar" (mitades-alternadas '(a b c)) (cons '(a c) '(b)))
(probar "A: un elemento" (mitades-alternadas '(sol)) (cons '(sol) '()))
(probar "A: la vacía" (mitades-alternadas '()) (cons '() '()))
(probar "A: las mitades conservan el orden" (mitades-alternadas '(1 2 3 4 5 6 7)) (cons '(1 3 5 7) '(2 4 6)))
(probar "B: el ejemplo de MacLennan" (partida-al-medio '(2 3 1 7 3 6)) (cons '(2 3 1) '(7 3 6)))
(probar "B: largo impar, la segunda es la más larga" (partida-al-medio '(1 2 3 4 5)) (cons '(1 2) '(3 4 5)))
(probar "B: un elemento" (partida-al-medio '(x)) (cons '() '(x)))
(probar "B: la vacía" (partida-al-medio '()) (cons '() '()))
(probar "C: con <" (ordenada-por-mezcla-alternada < '(5 2 8 1 9 3)) '(1 2 3 5 8 9))
(probar "C: con >" (ordenada-por-mezcla-alternada > '(5 2 8 1 9 3)) '(9 8 5 3 2 1))
(probar "C: cadenas" (ordenada-por-mezcla-alternada string<? '("pera" "kiwi" "banana" "anana"))
        '("anana" "banana" "kiwi" "pera"))
(probar "C: con repetidos" (ordenada-por-mezcla-alternada < '(4 1 4 2 1)) '(1 1 2 4 4))
(probar "C: pares por su cdr, sin empates"
        (ordenada-por-mezcla-alternada (lambda (p q) (< (cdr p) (cdr q)))
                                       '((ana . 7) (luis . 9) (eva . 5)))
        '((eva . 5) (ana . 7) (luis . 9)))
(probar "C: la vacía" (ordenada-por-mezcla-alternada < '()) '())
(probar "C: un elemento" (ordenada-por-mezcla-alternada < '(3)) '(3))
(probar "C: ya ordenada" (ordenada-por-mezcla-alternada < '(1 2 3 4 5 6 7 8)) '(1 2 3 4 5 6 7 8))
(probar "D: el ejemplo" (mezcla-de-todas < '((1 5 9) (2 3) () (4 8))) '(1 2 3 4 5 8 9))
(probar "D: con >" (mezcla-de-todas > '((9 4) (7 6 1) (8))) '(9 8 7 6 4 1))
(probar "D: ninguna lista" (mezcla-de-todas < '()) '())
(probar "D: una sola lista" (mezcla-de-todas < '((2 4 6))) '(2 4 6))
(probar "D: cadenas" (mezcla-de-todas string<? '(("eva" "sol") ("ana"))) '("ana" "eva" "sol"))
