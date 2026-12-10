; fuentes: 61A-H11.2
;;; propuesto
; Una fracción propia es un racional exacto q, con 0 <= q < 1.
; A. digitos-decimales: el flujo de los dígitos decimales de q, después
;    de la coma. Si la expansión termina, sigue con ceros.
;    (primeros 8 (digitos-decimales 1/7))      ; ⇒ (1 4 2 8 5 7 1 4)
;    (primeros 4 (digitos-decimales 1/2))      ; ⇒ (5 0 0 0)
; B. aproximacion-decimal: el racional exacto que escriben los primeros
;    n dígitos de q: 0,d1 d2 ... dn. Con los dígitos de A.
;    (aproximacion-decimal 1/7 4)              ; ⇒ 357/2500
;    (357/2500 es 0,1428.)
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

; firma: numero -> (flujo-de natural)
(define (digitos-decimales q)
  ...)

; firma: numero natural -> numero
(define (aproximacion-decimal q n)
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

; A. Multiplicar por 10 corre la coma un lugar: la parte entera de 10q
; es el primer dígito, y lo que sobra, 10q menos ese dígito, es otra
; fracción propia, cuyos dígitos son los que siguen.
; firma: numero -> (flujo-de natural)
(define (digitos-decimales q)
  (let ((digito (floor (* 10 q))))
    (cons digito (delay (digitos-decimales (- (* 10 q) digito))))))

; B. Los dígitos, leídos como un entero de n cifras, a la manera de
; Horner, y divididos por 10 a la n.
; firma: numero natural -> numero
(define (aproximacion-decimal q n)
  (let leido ((digitos (primeros n (digitos-decimales q)))
              (entero 0))
    (if (null? digitos)
        (/ entero (expt 10 n))
        (leido (cdr digitos) (+ (* 10 entero) (car digitos))))))
;;; alternativa division-larga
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

; mapa-flujo, del ejemplo 6-3-flujos.
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; A. La división de la escuela, con enteros: el flujo de los restos, y
; de cada resto r, el dígito que da 10r dividido por el denominador.
(define (digitos-decimales q)
  (let ((divisor (denominator q)))
    (mapa-flujo (lambda (resto) (quotient (* 10 resto) divisor))
                (let restos ((resto (numerator q)))
                  (cons resto (delay (restos (remainder (* 10 resto) divisor))))))))

; B. Sin los dígitos: correr la coma n lugares, quedarse con la parte
; entera y volver a correrla.
(define (aproximacion-decimal q n)
  (/ (floor (* q (expt 10 n))) (expt 10 n)))
;;; pruebas
(probar "A: un séptimo"
        (primeros 12 (digitos-decimales 1/7))
        '(1 4 2 8 5 7 1 4 2 8 5 7))
(probar "A: una expansión que termina sigue con ceros"
        (primeros 6 (digitos-decimales 5/8))
        '(6 2 5 0 0 0))
(probar "A: un tercio"
        (primeros 5 (digitos-decimales 1/3))
        '(3 3 3 3 3))
(probar "A: cero"
        (primeros 3 (digitos-decimales 0))
        '(0 0 0))
(probar "A: un período que empieza tarde"
        (primeros 8 (digitos-decimales 7/12))
        '(5 8 3 3 3 3 3 3))
(probar "A: el último dígito del período de 1/97, en la posición 95"
        (elemento (digitos-decimales 1/97) 95)
        7)
(probar "B: cuatro dígitos de un séptimo"
        (aproximacion-decimal 1/7 4)
        357/2500)
(probar "B: tres dígitos de dos tercios"
        (aproximacion-decimal 2/3 3)
        333/500)
(probar "B: una expansión que termina da la fracción"
        (aproximacion-decimal 1/8 5)
        1/8)
(probar "B: con ningún dígito"
        (aproximacion-decimal 1/7 0)
        0)
(probar "B: el error es menor que una unidad del último dígito"
        (let ((q 22/97))
          (list (<= (aproximacion-decimal q 15) q)
                (< (- q (aproximacion-decimal q 15)) (expt 10 -15))))
        '(#t #t))
