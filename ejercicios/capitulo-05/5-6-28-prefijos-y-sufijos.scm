; fuentes: HtDP2e-ej-274
;;; propuesto
; plegar-derecha, plegar-izquierda y mapeo-aplanado ya están escritas.
; Ninguna de las tres funciones se llama a sí misma.
; A. sufijos: todos los sufijos de l, del más largo (l) al más corto
;    (la vacía), con un plegado.
; B. prefijos: todos los prefijos de l, del más corto (la vacía) al más
;    largo (l), con un plegado.
; C. tramos: todos los tramos no vacíos de elementos consecutivos de l:
;    primero los que empiezan en el primer elemento, del más corto al
;    más largo; después los que empiezan en el segundo, y así. Con A, B
;    y mapeo-aplanado.
; (sufijos '(a b c))                             ; ⇒ ((a b c) (b c) (c) ())
; (prefijos '(a b c))                            ; ⇒ (() (a) (a b) (a b c))
; (tramos '(a b c))                              ; ⇒ ((a) (a b) (a b c) (b) (b c) (c))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (sufijos l)
  ...)

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (prefijos l)
  ...)

; firma: (lista-de a) -> (lista-de (lista-no-vacia-de a))
(define (tramos l)
  ...)
;;; solucion
; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; El sufijo más largo del resto es el resto: con x adelante, es el
; sufijo más largo de la lista entera.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (sufijos l)
  (plegar-derecha (lambda (x sufijos-del-resto)
                    (cons (cons x (car sufijos-del-resto)) sufijos-del-resto))
                  (list '())
                  l))

; Cada prefijo del resto, con x adelante, es un prefijo de la lista; y
; falta la vacía, que va primero.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (prefijos l)
  (plegar-derecha (lambda (x prefijos-del-resto)
                    (cons '() (map (lambda (p) (cons x p)) prefijos-del-resto)))
                  (list '())
                  l))

; Un tramo es un prefijo no vacío de un sufijo.
; firma: (lista-de a) -> (lista-de (lista-no-vacia-de a))
(define (tramos l)
  (mapeo-aplanado (lambda (s) (cdr (prefijos s))) (sufijos l)))
;;; alternativa con-plegar-izquierda
; Por la izquierda, lo acumulado es la lista de prefijos al revés: el
; prefijo nuevo es el último con x al final. Los sufijos salen igual
; plegando la lista dada vuelta.
; firma: (b a -> b) b (lista-de a) -> b
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

; firma: (a -> (lista-de b)) (lista-de a) -> (lista-de b)
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (sufijos l)
  (plegar-izquierda (lambda (hechos x) (cons (cons x (car hechos)) hechos))
                    (list '())
                    (reverse l)))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (prefijos l)
  (reverse (plegar-izquierda (lambda (hechos x)
                               (cons (append (car hechos) (list x)) hechos))
                             (list '())
                             l)))

; firma: (lista-de a) -> (lista-de (lista-no-vacia-de a))
(define (tramos l)
  (mapeo-aplanado (lambda (s) (cdr (prefijos s))) (sufijos l)))
;;; alternativa con-recursion
; Las del ejercicio 3-6-34, con su propia recursión, y los tramos con
; una recursión sobre los sufijos.
; firma: (lista-de a) -> (lista-de (lista-de a))
(define (sufijos l)
  (if (null? l)
      (list '())
      (cons l (sufijos (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista-de a))
(define (prefijos l)
  (if (null? l)
      (list '())
      (cons '() (map (lambda (p) (cons (car l) p)) (prefijos (cdr l))))))

; firma: (lista-de a) -> (lista-de (lista-no-vacia-de a))
(define (tramos l)
  (if (null? l)
      '()
      (append (cdr (prefijos l)) (tramos (cdr l)))))
;;; pruebas
(probar "A: tres elementos" (sufijos '(a b c)) '((a b c) (b c) (c) ()))
(probar "A: la vacía" (sufijos '()) '(()))
(probar "A: uno" (sufijos '(x)) '((x) ()))
(probar "A: cuántos" (length (sufijos '(1 2 3 4 5))) 6)
(probar "A: con sublistas" (sufijos '((1) 2)) '(((1) 2) (2) ()))

(probar "B: tres elementos" (prefijos '(a b c)) '(() (a) (a b) (a b c)))
(probar "B: la vacía" (prefijos '()) '(()))
(probar "B: uno" (prefijos '(x)) '(() (x)))
(probar "B: cuántos" (length (prefijos '(1 2 3 4 5))) 6)
(probar "B: con repetidos" (prefijos '(7 7)) '(() (7) (7 7)))

(probar "C: tres elementos" (tramos '(a b c)) '((a) (a b) (a b c) (b) (b c) (c)))
(probar "C: la vacía" (tramos '()) '())
(probar "C: uno" (tramos '(x)) '((x)))
(probar "C: cuántos" (length (tramos '(1 2 3 4))) 10)
(probar "C: dos" (tramos '(1 2)) '((1) (1 2) (2)))
