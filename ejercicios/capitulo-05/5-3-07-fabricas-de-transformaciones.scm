; fuentes: CA-5.7, CA-7.46, CA-7.52, USM-T4-7
;;; propuesto
; A. elevador-a: recibe un exponente n y devuelve la función que eleva un
;    número a la n, con expt.
; B. escalador: recibe un factor y devuelve la función que, de una lista
;    de números, da la lista de cada uno multiplicado por el factor.
; C. combinador-de-listas: recibe una operación de dos argumentos y
;    devuelve la función que, de dos listas del mismo largo, da la lista
;    de la operación aplicada a los elementos de la misma posición.
; D. Una lista de bits es una lista de ceros y unos. Con
;    combinador-de-listas, en una línea cada una: y-de-bits (1 donde las
;    dos listas tienen 1), o-de-bits (1 donde alguna tiene 1) y
;    o-exclusivo-de-bits (1 donde una sola tiene 1).
; ((elevador-a 3) 2)                               ; ⇒ 8
; ((escalador 5) '(1 2 3 4))                       ; ⇒ (5 10 15 20)
; ((combinador-de-listas +) '(1 2 3) '(2 4 6))     ; ⇒ (3 6 9)
; (y-de-bits '(1 1 0 0) '(1 0 1 0))                ; ⇒ (1 0 0 0)

; firma: numero -> (numero -> numero)
(define (elevador-a n)
  ...)

; firma: numero -> ((lista-de numero) -> (lista-de numero))
(define (escalador factor)
  ...)

; firma: (a b -> c) -> ((lista-de a) (lista-de b) -> (lista-de c))
(define (combinador-de-listas op)
  ...)

; firma: (lista-de natural) (lista-de natural) -> (lista-de natural)
(define y-de-bits
  ...)

; firma: (lista-de natural) (lista-de natural) -> (lista-de natural)
(define o-de-bits
  ...)

; firma: (lista-de natural) (lista-de natural) -> (lista-de natural)
(define o-exclusivo-de-bits
  ...)
;;; solucion
; firma: numero -> (numero -> numero)
(define (elevador-a n)
  (lambda (x) (expt x n)))

; firma: numero -> ((lista-de numero) -> (lista-de numero))
(define (escalador factor)
  (lambda (l)
    (map (lambda (x) (* factor x)) l)))

; map con dos listas ya aplica una operación a los elementos de la
; misma posición: la fábrica fija la operación y espera las listas.
; firma: (a b -> c) -> ((lista-de a) (lista-de b) -> (lista-de c))
(define (combinador-de-listas op)
  (lambda (a b) (map op a b)))

; Con ceros y unos, el mínimo es 1 solo si los dos son 1, y el máximo es
; 1 si alguno es 1.
; firma: (lista-de natural) (lista-de natural) -> (lista-de natural)
(define y-de-bits (combinador-de-listas min))

; firma: (lista-de natural) (lista-de natural) -> (lista-de natural)
(define o-de-bits (combinador-de-listas max))

; firma: (lista-de natural) (lista-de natural) -> (lista-de natural)
(define o-exclusivo-de-bits
  (combinador-de-listas (lambda (x y) (if (= x y) 0 1))))
;;; alternativa con-recursion
; Las dos fábricas con su propia recursión, en una función interna que
; ve el dato de la fábrica, como aplicada-si del ejemplo 5-3-aplica-si.
; firma: numero -> (numero -> numero)
(define (elevador-a n)
  (lambda (x) (expt x n)))

; firma: numero -> ((lista-de numero) -> (lista-de numero))
(define (escalador factor)
  (define (escalada l)
    (if (null? l)
        '()
        (cons (* factor (car l)) (escalada (cdr l)))))
  escalada)

; firma: (a b -> c) -> ((lista-de a) (lista-de b) -> (lista-de c))
(define (combinador-de-listas op)
  (define (combinadas a b)
    (if (null? a)
        '()
        (cons (op (car a) (car b)) (combinadas (cdr a) (cdr b)))))
  combinadas)

; firma: (lista-de natural) (lista-de natural) -> (lista-de natural)
(define y-de-bits (combinador-de-listas min))

; firma: (lista-de natural) (lista-de natural) -> (lista-de natural)
(define o-de-bits (combinador-de-listas max))

; firma: (lista-de natural) (lista-de natural) -> (lista-de natural)
(define o-exclusivo-de-bits
  (combinador-de-listas (lambda (x y) (if (= x y) 0 1))))
;;; alternativa con-aritmetica
; escalador con multiplicador, del ejemplo 5-3-fabricas: una fábrica
; que usa otra. Los bits, con cuentas: con ceros y unos, el producto es
; el y, y el resto de dividir la suma por 2 es el o exclusivo.
; firma: numero -> (numero -> numero)
(define (multiplicador k)
  (lambda (x) (* k x)))

; firma: numero -> (numero -> numero)
(define (elevador-a n)
  (lambda (x) (expt x n)))

; firma: numero -> ((lista-de numero) -> (lista-de numero))
(define (escalador factor)
  (lambda (l) (map (multiplicador factor) l)))

; firma: (a b -> c) -> ((lista-de a) (lista-de b) -> (lista-de c))
(define (combinador-de-listas op)
  (lambda (a b) (map op a b)))

; firma: (lista-de natural) (lista-de natural) -> (lista-de natural)
(define y-de-bits (combinador-de-listas *))

; firma: (lista-de natural) (lista-de natural) -> (lista-de natural)
(define o-de-bits
  (combinador-de-listas (lambda (x y) (- (+ x y) (* x y)))))

; firma: (lista-de natural) (lista-de natural) -> (lista-de natural)
(define o-exclusivo-de-bits
  (combinador-de-listas (lambda (x y) (remainder (+ x y) 2))))
;;; pruebas
(probar "A: un cuadrado" ((elevador-a 2) 7) 49)
(probar "A: un cubo negativo" ((elevador-a 3) -2) -8)
(probar "A: exponente 0" ((elevador-a 0) 5) 1)
(probar "A: exponente -1" ((elevador-a -1) 4) 1/4)
(probar "A: con map" (map (elevador-a 3) '(1 2 3)) '(1 8 27))
(probar "A: dos elevadores a la vez"
        (let ((al-cuadrado (elevador-a 2)) (al-cubo (elevador-a 3)))
          (list (al-cuadrado 4) (al-cubo 4)))
        '(16 64))
(probar "B: por 5" ((escalador 5) '(1 2 3 4)) '(5 10 15 20))
(probar "B: por -1" ((escalador -1) '(3 0 -2)) '(-3 0 2))
(probar "B: por un medio" ((escalador 1/2) '(4 3)) '(2 3/2))
(probar "B: la lista vacía" ((escalador 7) '()) '())
(probar "B: dos escaladores a la vez"
        (let ((por-dos (escalador 2)) (por-diez (escalador 10)))
          (list (por-dos '(1 2)) (por-diez '(1 2))))
        '((2 4) (10 20)))
(probar-error "B: la fábrica recibe un solo argumento" (escalador 5 '(1 2)))
(probar "C: sumas" ((combinador-de-listas +) '(1 2 3) '(2 4 6)) '(3 6 9))
(probar "C: productos" ((combinador-de-listas *) '(1 2 3) '(2 4 6)) '(2 8 18))
(probar "C: restas, en orden" ((combinador-de-listas -) '(10 20) '(1 2)) '(9 18))
(probar "C: pares" ((combinador-de-listas cons) '(a b) '(1 2)) '((a . 1) (b . 2)))
(probar "C: las listas vacías" ((combinador-de-listas +) '() '()) '())
(probar "C: dos combinadores a la vez"
        (let ((mayores (combinador-de-listas max)) (listas (combinador-de-listas list)))
          (list (mayores '(1 9) '(5 2)) (listas '(1 9) '(5 2))))
        '((5 9) ((1 5) (9 2))))
(probar "D: y" (y-de-bits '(1 1 0 0) '(1 0 1 0)) '(1 0 0 0))
(probar "D: o" (o-de-bits '(1 1 0 0) '(1 0 1 0)) '(1 1 1 0))
(probar "D: o exclusivo" (o-exclusivo-de-bits '(1 1 0 0) '(1 0 1 0)) '(0 1 1 0))
(probar "D: o exclusivo consigo misma" (o-exclusivo-de-bits '(1 0 1 1) '(1 0 1 1)) '(0 0 0 0))
(probar "D: y con unos" (y-de-bits '(1 0 1 1 0) '(1 1 1 1 1)) '(1 0 1 1 0))
(probar "D: o con ceros" (o-de-bits '(0 0 1 0) '(0 0 0 0)) '(0 0 1 0))
(probar "D: listas vacías" (list (y-de-bits '() '()) (o-de-bits '() '())) '(() ()))
