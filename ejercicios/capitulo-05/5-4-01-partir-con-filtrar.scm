; fuentes: FRSF-rkt03-B1, FRSF-guia2-ej20, HtDP2e-ej-429, CHI-EJ-3.2/3.3, C311-F24-a1-4, C311-a1-5, PY-sp23-hw09.my-filter, CHI-T10-1
;;; propuesto
; A. filtrar: los elementos de l que cumplen p, en el orden de l.
;    Escribirla sin mirar el texto de la sección.
; B. rechazados: los elementos de l que no cumplen p, en el orden de l.
;    Sin recursión: rechazados no se llama a sí misma, sino que usa
;    filtrar.
; C. particion, del ejercicio 3-5-32: el par (menores . mayores-o-iguales)
;    con los números de l menores que x y los mayores o iguales, cada
;    lista en el orden de l. También sin recursión, con filtrar.
; (filtrar even? '(1 2 3 4 5 6))           ; ⇒ (2 4 6)
; (rechazados even? '(1 2 3 4 5 6))        ; ⇒ (1 3 5)
; (particion 5 '(7 2 5 9 1))               ; ⇒ ((2 1) 7 5 9)
; El par ((2 1) . (7 5 9)) se escribe ((2 1) 7 5 9).

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  ...)

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  ...)

; firma: numero (lista-de numero) -> (par-de (lista-de numero) (lista-de numero))
(define (particion x l)
  ...)
;;; solucion
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Los que no cumplen p son los que cumplen la pregunta contraria.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (filtrar (lambda (x) (not (p x))) l))

; La misma pregunta separa los menores, y los que no la cumplen son los
; mayores o iguales.
; firma: numero (lista-de numero) -> (par-de (lista-de numero) (lista-de numero))
(define (particion x l)
  (let ((menor-que-x? (lambda (y) (< y x))))
    (cons (filtrar menor-que-x? l)
          (rechazados menor-que-x? l))))
;;; alternativa dos-preguntas
; Cada lista con su propia pregunta: < para una, >= para la otra.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (filtrar (lambda (x) (not (p x))) l))

; firma: numero (lista-de numero) -> (par-de (lista-de numero) (lista-de numero))
(define (particion x l)
  (cons (filtrar (lambda (y) (< y x)) l)
        (filtrar (lambda (y) (>= y x)) l)))
;;; alternativa de-primer-orden
; Las versiones recursivas, sin filtrar: rechazados es el molde
; «filtrar» con las dos ramas cambiadas, y particion es la de 3-5-32,
; que recorre la lista una sola vez.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (cond ((null? l) '())
        ((p (car l)) (rechazados p (cdr l)))
        (else (cons (car l) (rechazados p (cdr l))))))

; firma: numero (lista-de numero) -> (par-de (lista-de numero) (lista-de numero))
(define (particion x l)
  (if (null? l)
      (cons '() '())
      (let ((del-resto (particion x (cdr l))))
        (if (< (car l) x)
            (cons (cons (car l) (car del-resto)) (cdr del-resto))
            (cons (car del-resto) (cons (car l) (cdr del-resto)))))))
;;; pruebas
(probar "A: el ejemplo" (filtrar even? '(1 2 3 4 5 6)) '(2 4 6))
(probar "A: la lista vacía" (filtrar odd? '()) '())
(probar "A: ninguno cumple" (filtrar negative? '(1 2 3)) '())
(probar "A: todos cumplen" (filtrar symbol? '(a b c)) '(a b c))
(probar "A: con una lambda" (filtrar (lambda (x) (> x 2)) '(1 2 3 4)) '(3 4))
(probar "A: listas como elementos" (filtrar list? '((1 2 3) 3 (12 3))) '((1 2 3) (12 3)))
(probar "A: el orden se conserva" (filtrar odd? '(9 4 1 7 2)) '(9 1 7))

(probar "B: el ejemplo" (rechazados even? '(1 2 3 4 5 6)) '(1 3 5))
(probar "B: la lista vacía" (rechazados even? '()) '())
(probar "B: todos cumplen, no queda nadie" (rechazados number? '(1 2)) '())
(probar "B: con una lambda" (rechazados (lambda (s) (eq? s 'no)) '(si no si no tal))
        '(si si tal))
(probar "B: cadenas" (rechazados (lambda (s) (< (string-length s) 4)) '("sol" "luna" "mar" "cielo"))
        '("luna" "cielo"))
(probar "B: entre los dos están todos"
        (+ (length (filtrar even? '(5 8 1 4 4))) (length (rechazados even? '(5 8 1 4 4))))
        5)

(probar "C: el ejemplo" (particion 5 '(7 2 5 9 1)) '((2 1) 7 5 9))
(probar "C: el pivote va con los mayores" (particion 4 '(4 4 1 4)) '((1) 4 4 4))
(probar "C: la vacía" (particion 0 '()) '(()))
(probar "C: todos menores" (particion 10 '(1 2)) '((1 2)))
(probar "C: todos mayores o iguales" (particion 0 '(1 2)) '(() 1 2))
(probar "C: negativos y racionales" (particion 0 '(-1/2 3 0 -7)) '((-1/2 -7) 3 0))
