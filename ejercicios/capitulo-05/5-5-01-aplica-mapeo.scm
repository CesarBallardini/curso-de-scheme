; fuentes: FRSF-rkt03-B5, FRSF-rkt03-B6, UA06-C4-E6, DP-ej-chequear-jugada
;;; propuesto
; componer, filtrar y todos? ya están escritas.
; A. encadenada: recibe una lista de funciones de un argumento y devuelve
;    la función que las aplica en orden: primero la primera, al
;    resultado la segunda, y así. Con la lista vacía, la función que
;    devuelve su argumento sin cambios.
; B. mapeo-encadenado: aplica a cada elemento de l todas las funciones
;    de fs, en ese orden. Sin recursión: con map y encadenada.
; C. filtro-de-todos: recibe una lista de predicados y devuelve la
;    función que, aplicada a una lista, da los elementos que cumplen
;    todos los predicados, en su orden. Los predicados se prueban en el
;    orden de la lista, y cuando uno falla, los siguientes ya no se
;    aplican a ese elemento.
; ((encadenada (list car cdr)) '((1 2) 3))                   ; ⇒ (2)
; (mapeo-encadenado (list (lambda (x) (+ x 1)) (lambda (x) (* x 2)))
;                   '(1 2 3))                                ; ⇒ (4 6 8)
; ((filtro-de-todos (list odd? (lambda (x) (> x 2)))) '(4 1 3 7 6 5))
;                                                            ; ⇒ (3 7 5)

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (lista-de (a -> a)) -> (a -> a)
(define (encadenada fs)
  ...)

; firma: (lista-de (a -> a)) (lista-de a) -> (lista-de a)
(define (mapeo-encadenado fs l)
  ...)

; firma: (lista-de (a -> booleano)) -> ((lista-de a) -> (lista-de a))
(define (filtro-de-todos ps)
  ...)
;;; solucion
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Sin funciones, nada que aplicar: la identidad. Si no, primero la
; primera, y al resultado, la cadena del resto.
; firma: (lista-de (a -> a)) -> (a -> a)
(define (encadenada fs)
  (if (null? fs)
      (lambda (x) x)
      (componer (encadenada (cdr fs)) (car fs))))

; firma: (lista-de (a -> a)) (lista-de a) -> (lista-de a)
(define (mapeo-encadenado fs l)
  (map (encadenada fs) l))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; Un elemento x queda si todos los predicados de ps, aplicados a x, dan
; verdadero. La pregunta que se hace a cada predicado p es (p x).
; firma: (lista-de (a -> booleano)) -> ((lista-de a) -> (lista-de a))
(define (filtro-de-todos ps)
  (lambda (l)
    (filtrar (lambda (x) (todos? (lambda (p) (p x)) ps)) l)))
;;; alternativa filtros-encadenados
; Un filtro por predicado, y los filtros encadenados con encadenada: el
; segundo filtra lo que dejó el primero, y así.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de (a -> a)) -> (a -> a)
(define (encadenada fs)
  (if (null? fs)
      (lambda (x) x)
      (componer (encadenada (cdr fs)) (car fs))))

; firma: (lista-de (a -> a)) (lista-de a) -> (lista-de a)
(define (mapeo-encadenado fs l)
  (map (encadenada fs) l))

; firma: (lista-de (a -> booleano)) -> ((lista-de a) -> (lista-de a))
(define (filtro-de-todos ps)
  (encadenada (map (lambda (p) (lambda (l) (filtrar p l))) ps)))
;;; alternativa de-primer-orden
; Sin componer: la cadena aplica las funciones a un valor con una
; recursión sobre fs, y el filtro pregunta por cada predicado con otra.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (lista-de (a -> a)) -> (a -> a)
(define (encadenada fs)
  (lambda (x)
    (let aplicadas ((fs fs) (valor x))
      (if (null? fs)
          valor
          (aplicadas (cdr fs) ((car fs) valor))))))

; firma: (lista-de (a -> a)) (lista-de a) -> (lista-de a)
(define (mapeo-encadenado fs l)
  (map (encadenada fs) l))

; firma: (lista-de (a -> booleano)) a -> booleano
(define (cumple-todos? ps x)
  (or (null? ps)
      (and ((car ps) x) (cumple-todos? (cdr ps) x))))

; firma: (lista-de (a -> booleano)) -> ((lista-de a) -> (lista-de a))
(define (filtro-de-todos ps)
  (lambda (l)
    (filtrar (lambda (x) (cumple-todos? ps x)) l)))
;;; pruebas
(probar "A: car después de cdr" ((encadenada (list cdr car)) '(1 2 3)) 2)
(probar "A: cdr después de car" ((encadenada (list car cdr)) '((1 2) 3)) '(2))
(probar "A: sin funciones, la identidad" ((encadenada '()) 'colcha) 'colcha)
(probar "A: una sola función" ((encadenada (list abs)) -7) 7)
(probar "A: el orden importa"
        (list ((encadenada (list (lambda (x) (+ x 1)) (lambda (x) (* x x)))) 3)
              ((encadenada (list (lambda (x) (* x x)) (lambda (x) (+ x 1)))) 3))
        '(16 10))
(probar "A: tres funciones" ((encadenada (list - abs (lambda (x) (* 10 x)))) 4) 40)

(probar "B: el ejemplo"
        (mapeo-encadenado (list (lambda (x) (+ x 1)) (lambda (x) (* x 2))) '(1 2 3))
        '(4 6 8))
(probar "B: selectores sobre listas"
        (mapeo-encadenado (list cdr car) '((1 2 3) (a b c) ("hola" "chau")))
        '(2 b "chau"))
(probar "B: sin funciones" (mapeo-encadenado '() '(5 6)) '(5 6))
(probar "B: la lista vacía" (mapeo-encadenado (list abs) '()) '())
(probar "B: cadenas" (mapeo-encadenado (list string->list length) '("sol" "" "luna"))
        '(3 0 4))

(probar "C: dos predicados" ((filtro-de-todos (list odd? (lambda (x) (> x 2)))) '(4 1 3 7 6 5))
        '(3 7 5))
(probar "C: un intervalo"
        ((filtro-de-todos (list (lambda (x) (> x 2)) (lambda (x) (< x 4)))) '(4 2 3 5 1 6))
        '(3))
(probar "C: un solo predicado" ((filtro-de-todos (list even?)) '(4 2 3 5 1 6)) '(4 2 6))
(probar "C: sin predicados quedan todos" ((filtro-de-todos '()) '(c a b)) '(c a b))
(probar "C: predicados que se contradicen" ((filtro-de-todos (list even? odd?)) '(1 2 3)) '())
(probar "C: dos filtros a la vez"
        (let ((pares (filtro-de-todos (list even?)))
              (cortos (filtro-de-todos (list string? (lambda (s) (< (string-length s) 4))))))
          (list (pares '(1 2 3 4)) (cortos '("sol" 7 "luna" "mar"))))
        '((2 4) ("sol" "mar")))
