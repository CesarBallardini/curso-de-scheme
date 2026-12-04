; fuentes: L99-P41
;;; propuesto
; composiciones-de-goldbach: para cada par n de a a b, mayor que 2, la
; terna (n p q) con la composición (p q) que da goldbach (ejercicio 3-6-02).
; con-primos-mayores: las mismas ternas, solo las que tienen los dos primos
; mayores que el límite.
; goldbach ya está escrita.
; (composiciones-de-goldbach 9 14) ; ⇒ ((10 3 7) (12 5 7) (14 3 11))

; firma: natural -> natural
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: natural -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; firma: natural natural -> (lista natural natural)
(define (goldbach-desde p n)
  (if (and (primo? p) (primo? (- n p)))
      (list p (- n p))
      (goldbach-desde (+ p 1) n)))

; firma: natural -> (lista natural natural)
(define (goldbach n)
  (goldbach-desde 2 n))

; firma: natural natural -> (lista-de (lista natural natural natural))
(define (composiciones-de-goldbach a b)
  ...)

; firma: natural natural natural -> (lista-de (lista natural natural natural))
(define (con-primos-mayores a b limite)
  ...)
;;; solucion
; firma: natural -> natural
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((> (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

; firma: natural -> booleano
(define (primo? n)
  (and (> n 1)
       (= (menor-divisor n) n)))

; firma: natural natural -> (lista natural natural)
(define (goldbach-desde p n)
  (if (and (primo? p) (primo? (- n p)))
      (list p (- n p))
      (goldbach-desde (+ p 1) n)))

; firma: natural -> (lista natural natural)
(define (goldbach n)
  (goldbach-desde 2 n))

; Como pares-entre del ejercicio 3-6-07: se saltean los impares y los que
; no pasan de 2.
; firma: natural natural -> (lista-de (lista natural natural natural))
(define (composiciones-de-goldbach a b)
  (cond ((> a b) '())
        ((and (even? a) (> a 2))
         (cons (cons a (goldbach a)) (composiciones-de-goldbach (+ a 1) b)))
        (else (composiciones-de-goldbach (+ a 1) b))))

; mayores-que: las ternas cuyos dos primos pasan el límite. Basta mirar el
; primero, que es el menor.
; firma: natural (lista-de (lista natural natural natural)) -> (lista-de (lista natural natural natural))
(define (mayores-que limite ternas)
  (cond ((null? ternas) '())
        ((> (car (cdr (car ternas))) limite)
         (cons (car ternas) (mayores-que limite (cdr ternas))))
        (else (mayores-que limite (cdr ternas)))))

; firma: natural natural natural -> (lista-de (lista natural natural natural))
(define (con-primos-mayores a b limite)
  (mayores-que limite (composiciones-de-goldbach a b)))
;;; pruebas
(probar "de 9 a 14" (composiciones-de-goldbach 9 14) '((10 3 7) (12 5 7) (14 3 11)))
(probar "desde 1" (composiciones-de-goldbach 1 6) '((4 2 2) (6 3 3)))
(probar "ninguno" (composiciones-de-goldbach 7 7) '())
(probar "cuántos de 4 a 100" (length (composiciones-de-goldbach 4 100)) 49)
(probar "primos mayores que 50" (con-primos-mayores 900 1000 50) '((992 73 919)))
(probar "primos mayores que 10" (con-primos-mayores 90 130 10)
        '((98 19 79) (122 13 109) (124 11 113) (126 13 113) (128 19 109)))
