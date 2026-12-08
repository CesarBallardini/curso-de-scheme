; fuentes: ML-7.4, ML-7.5
;;; propuesto
; Los conjuntos son predicados, como en la sección 5.7.
; - conjunto-de-pares: el producto cartesiano de los conjuntos a y b,
;   el conjunto de los pares (x . y) con x en a e y en b.
; - con-seno-negativo: el conjunto de los números cuyo seno es negativo.
; - divisibles-por: el conjunto de los enteros divisibles por n.
; - bisiestos: el conjunto de los años bisiestos. Un año es bisiesto
;   si es divisible por 4 y no por 100, o si es divisible por 400.
; (pertenece? '(3 . sol) (conjunto-de-pares odd? (conjunto-de-lista '(sol luna))))
;                                                      ; ⇒ #t
; (pertenece? 4 con-seno-negativo)                     ; ⇒ #t
; (pertenece? 12 (divisibles-por 5))                   ; ⇒ #f
; (pertenece? 1900 bisiestos)                          ; ⇒ #f

; Del ejemplo 5-7-conjuntos-como-predicados, por si sirven.
; firma: a (a -> booleano) -> booleano
(define (pertenece? x c)
  (c x))

; firma: (lista-de a) -> (a -> booleano)
(define (conjunto-de-lista l)
  (lambda (x) (if (member x l) #t #f)))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (union a b)
  (lambda (x) (or (a x) (b x))))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (interseccion a b)
  (lambda (x) (and (a x) (b x))))

; firma: (a -> booleano) -> (a -> booleano)
(define (complemento c)
  (lambda (x) (not (c x))))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (diferencia a b)
  (interseccion a (complemento b)))

; De la sección 5.5.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> booleano) (b -> booleano) -> ((par-de a b) -> booleano)
(define (conjunto-de-pares a b)
  ...)

; firma: (numero -> booleano)
(define con-seno-negativo
  ...)

; firma: entero -> (entero -> booleano)
(define (divisibles-por n)
  ...)

; firma: (entero -> booleano)
(define bisiestos
  ...)
;;; solucion
; firma: a (a -> booleano) -> booleano
(define (pertenece? x c)
  (c x))

; firma: (lista-de a) -> (a -> booleano)
(define (conjunto-de-lista l)
  (lambda (x) (if (member x l) #t #f)))

; Un par está en el producto si su car está en a y su cdr, en b.
; firma: (a -> booleano) (b -> booleano) -> ((par-de a b) -> booleano)
(define (conjunto-de-pares a b)
  (lambda (par)
    (and (a (car par))
         (b (cdr par)))))

; La condición de la comprensión es el cuerpo de la lambda.
; firma: (numero -> booleano)
(define con-seno-negativo
  (lambda (x) (< (sin x) 0)))

; firma: entero -> (entero -> booleano)
(define (divisibles-por n)
  (lambda (k) (= (remainder k n) 0)))

; firma: (entero -> booleano)
(define bisiestos
  (lambda (k)
    (or (= (remainder k 400) 0)
        (and (= (remainder k 4) 0)
             (not (= (remainder k 100) 0))))))
;;; alternativa con-operaciones
; Cada conjunto armado con otros, sin mirar el valor: el producto es la
; intersección de dos conjuntos de pares, uno que mira el car y otro
; que mira el cdr; el seno negativo es negative? después de sin; los
; bisiestos son una unión y una diferencia de divisibles.
; firma: a (a -> booleano) -> booleano
(define (pertenece? x c)
  (c x))

; firma: (lista-de a) -> (a -> booleano)
(define (conjunto-de-lista l)
  (lambda (x) (if (member x l) #t #f)))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (union a b)
  (lambda (x) (or (a x) (b x))))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (interseccion a b)
  (lambda (x) (and (a x) (b x))))

; firma: (a -> booleano) -> (a -> booleano)
(define (complemento c)
  (lambda (x) (not (c x))))

; firma: (a -> booleano) (a -> booleano) -> (a -> booleano)
(define (diferencia a b)
  (interseccion a (complemento b)))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a -> booleano) (b -> booleano) -> ((par-de a b) -> booleano)
(define (conjunto-de-pares a b)
  (interseccion (componer a car) (componer b cdr)))

; firma: (numero -> booleano)
(define con-seno-negativo
  (componer negative? sin))

; firma: entero -> (entero -> booleano)
(define (divisibles-por n)
  (lambda (k) (= (remainder k n) 0)))

; firma: (entero -> booleano)
(define bisiestos
  (union (diferencia (divisibles-por 4) (divisibles-por 100))
         (divisibles-por 400)))
;;; pruebas
(define (pertenencias c valores)
  (map (lambda (x) (pertenece? x c)) valores))
(probar "pares de un infinito y un finito"
        (pertenencias (conjunto-de-pares odd? (conjunto-de-lista '(sol luna)))
                      '((3 . sol) (4 . sol) (3 . mar) (-1 . luna)))
        '(#t #f #f #t))
(probar "pares de dos infinitos"
        (pertenencias (conjunto-de-pares positive? negative?) '((1 . -1) (-1 . 1) (2 . 0)))
        '(#t #f #f))
(probar "el orden del par importa"
        (pertenencias (conjunto-de-pares even? odd?) '((2 . 3) (3 . 2)))
        '(#t #f))
(probar "con lambdas y cadenas"
        (pertenencias (conjunto-de-pares string? (lambda (n) (> n 10))) '(("pan" . 20) ("te" . 5)))
        '(#t #f))
(probar "el producto por un conjunto vacío"
        (pertenencias (conjunto-de-pares (conjunto-de-lista '()) even?) '((1 . 2) (2 . 4)))
        '(#f #f))
(probar "el producto de un producto"
        (pertenencias (conjunto-de-pares (conjunto-de-pares even? even?) (conjunto-de-lista '(x)))
                      '(((2 . 4) . x) ((2 . 3) . x) ((2 . 4) . y)))
        '(#t #f #f))
(probar "dos productos a la vez"
        (let ((p (conjunto-de-pares even? odd?))
              (q (conjunto-de-pares odd? even?)))
          (list (pertenece? '(2 . 3) p) (pertenece? '(2 . 3) q)))
        '(#t #f))
(probar "seno negativo con enteros" (pertenencias con-seno-negativo '(3 4 -1 1)) '(#f #t #t #f))
(probar "seno negativo cerca de pi, con racionales"
        (pertenencias con-seno-negativo '(22/7 3 355/113))
        '(#t #f #t))
(probar "seno negativo con inexactos" (pertenencias con-seno-negativo '(1.5 4.5 -0.5)) '(#f #t #t))
(probar-error "el seno de un símbolo" (pertenece? 'sol con-seno-negativo))
(probar "divisibles por 5" (pertenencias (divisibles-por 5) '(10 12 0 -15)) '(#t #f #t #t))
(probar "divisibles por 1" (pertenencias (divisibles-por 1) '(7 -3)) '(#t #t))
(probar "dos divisibles a la vez"
        (let ((d3 (divisibles-por 3))
              (d7 (divisibles-por 7)))
          (list (d3 21) (d7 21) (d3 14) (d7 14)))
        '(#t #t #f #t))
(probar "bisiestos comunes" (pertenencias bisiestos '(2024 2023 1996 2026)) '(#t #f #t #f))
(probar "los siglos" (pertenencias bisiestos '(1900 2000 2100 2400)) '(#f #t #f #t))
(probar "el producto de bisiestos y divisibles"
        (pertenencias (conjunto-de-pares bisiestos (divisibles-por 3)) '((2000 . 9) (2000 . 10) (1900 . 9)))
        '(#t #f #f))
