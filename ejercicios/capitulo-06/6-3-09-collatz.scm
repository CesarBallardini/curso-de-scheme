; fuentes: 61A-L11.4a, 61A-L11.4b
;;; propuesto
; La regla de Collatz, en paso-de-collatz: un par se divide por 2; a un
; impar se lo multiplica por 3 y se le suma 1.
; A. flujo-de-collatz: el flujo n, el paso de n, el paso de ese, ...
;    Después de 1 sigue con 4, 2, 1, 4, 2, 1, ...
;    (primeros 6 (flujo-de-collatz 3))   ; ⇒ (3 10 5 16 8 4)
; B. largo-de-collatz: cuántos números tiene la sucesión desde n hasta el
;    primer 1, los dos incluidos.
;    (largo-de-collatz 3)                    ; ⇒ 8
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

; paso-de-collatz, del ejemplo 5-7-construccion-condicional.
; firma: natural-positivo -> natural-positivo
(define (paso-de-collatz n)
  (if (even? n)
      (quotient n 2)
      (+ (* 3 n) 1)))

; firma: natural-positivo -> (flujo-de natural-positivo)
(define (flujo-de-collatz n)
  ...)

; firma: natural-positivo -> natural-positivo
(define (largo-de-collatz n)
  ...)
;;; solucion
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

; paso-de-collatz, del ejemplo 5-7-construccion-condicional.
; firma: natural-positivo -> natural-positivo
(define (paso-de-collatz n)
  (if (even? n)
      (quotient n 2)
      (+ (* 3 n) 1)))

; n, y la promesa de la sucesión desde el paso de n. Sin caso para 1:
; el flujo sigue.
(define (flujo-de-collatz n)
  (cons n (delay (flujo-de-collatz (paso-de-collatz n)))))

; Se recorre el flujo contando, hasta la primera cabeza igual a 1, como
; dia-del-primer-domingo del ejemplo 6-3-turnos.
(define (largo-de-collatz n)
  (let contados ((s (flujo-de-collatz n)))
    (if (= (cabeza s) 1)
        1
        (+ 1 (contados (cola s))))))
;;; alternativa con-iterado-y-primeros-mientras
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

; iterado, del ejercicio 6-3-01.
(define (iterado f x)
  (cons x (delay (iterado f (f x)))))

; primeros-mientras, del ejemplo 6-3-criba.
(define (primeros-mientras p s)
  (if (p (cabeza s))
      (cons (cabeza s) (primeros-mientras p (cola s)))
      '()))

; paso-de-collatz, del ejemplo 5-7-construccion-condicional.
(define (paso-de-collatz n)
  (if (even? n)
      (quotient n 2)
      (+ (* 3 n) 1)))

; La sucesión es la órbita de n por la regla.
(define (flujo-de-collatz n)
  (iterado paso-de-collatz n))

; Los números antes del primer 1, y uno más por el 1.
(define (largo-de-collatz n)
  (+ 1 (length (primeros-mientras (lambda (x) (not (= x 1)))
                                  (flujo-de-collatz n)))))
;;; pruebas
(probar "la sucesión desde 6, hasta llegar a 1"
        (primeros 9 (flujo-de-collatz 6))
        '(6 3 10 5 16 8 4 2 1))
(probar "después de 1 sigue 4, 2, 1"
        (primeros 7 (flujo-de-collatz 1))
        '(1 4 2 1 4 2 1))
(probar "la sucesión desde 7"
        (primeros 17 (flujo-de-collatz 7))
        '(7 22 11 34 17 52 26 13 40 20 10 5 16 8 4 2 1))
(probar "desde 27 sube hasta 9232"
        (elemento (flujo-de-collatz 27) 77)
        9232)
(probar "el largo desde 1 es 1"
        (largo-de-collatz 1)
        1)
(probar "los largos desde 1 hasta 10"
        (map largo-de-collatz '(1 2 3 4 5 6 7 8 9 10))
        '(1 2 8 3 6 9 17 4 20 7))
(probar "el largo desde 27"
        (largo-de-collatz 27)
        112)
(probar "el largo desde 97"
        (largo-de-collatz 97)
        119)
