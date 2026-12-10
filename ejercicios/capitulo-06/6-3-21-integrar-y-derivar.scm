; fuentes: MITP-ps9-L5, FT98-PS5-L5, MITP-ps9-L8, FT98-PS5-L8
;;; propuesto
; Una serie de potencias a0 + a1 x + a2 x^2 + a3 x^3 + ... se representa
; con el flujo de sus coeficientes: a0, a1, a2, a3, ...
; A. integral-de-serie: los coeficientes de la integral, sin el término
;    constante: a0/1, a1/2, a2/3, ... El elemento k es el coeficiente de
;    x^(k+1) en la integral; la constante se antepone aparte.
;    (primeros 4 (integral-de-serie (naturales-desde 1)))   ; ⇒ (1 1 1 1)
; B. derivada-de-serie: los coeficientes de la derivada: a1, 2 a2,
;    3 a3, ...
;    (primeros 4 (derivada-de-serie (naturales-desde 1)))   ; ⇒ (2 6 12 20)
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

(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

; combinar-flujos, del ejercicio 6-3-06.
(define (combinar-flujos f a b)
  (cons (f (cabeza a) (cabeza b))
        (delay (combinar-flujos f (cola a) (cola b)))))

; firma: (flujo-de numero) -> (flujo-de numero)
(define (integral-de-serie s)
  ...)

; firma: (flujo-de numero) -> (flujo-de numero)
(define (derivada-de-serie s)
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

; Un generador que lleva, junto con lo que falta de la serie, el
; divisor del coeficiente que sigue: 1, 2, 3, ...
(define (integral-de-serie s)
  (let desde ((resto s) (n 1))
    (cons (/ (cabeza resto) n)
          (delay (desde (cola resto) (+ n 1))))))

; La derivada empieza en a1: el generador arranca en la cola, con el
; factor 1.
(define (derivada-de-serie s)
  (let desde ((resto (cola s)) (n 1))
    (cons (* n (cabeza resto))
          (delay (desde (cola resto) (+ n 1))))))
;;; alternativa con-combinar-flujos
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

(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

(define (combinar-flujos f a b)
  (cons (f (cabeza a) (cabeza b))
        (delay (combinar-flujos f (cola a) (cola b)))))

; Cada coeficiente dividido por su posición más 1, posición por posición.
(define (integral-de-serie s)
  (combinar-flujos / s (naturales-desde 1)))

; Los coeficientes desde a1, cada uno por su posición en la serie.
(define (derivada-de-serie s)
  (combinar-flujos * (naturales-desde 1) (cola s)))
;;; pruebas
(probar "A: la integral de 1 + x + x^2 + ..."
        (primeros 5 (integral-de-serie (letrec ((unos (cons 1 (delay unos)))) unos)))
        '(1 1/2 1/3 1/4 1/5))
(probar "A: la integral de 1 + 2x + 3x^2 + ..."
        (primeros 5 (integral-de-serie (let desde ((n 1)) (cons n (delay (desde (+ n 1)))))))
        '(1 1 1 1 1))
(probar "A: el coeficiente de x^100 en la integral de 1 + x + x^2 + ..."
        (elemento (integral-de-serie (letrec ((unos (cons 1 (delay unos)))) unos)) 99)
        1/100)
(probar "A: no mira la cola para dar el primero"
        (cabeza (integral-de-serie (cons 6 (delay (/ 1 0)))))
        6)
(probar "B: la derivada de 1 + 2x + 3x^2 + ..."
        (primeros 4 (derivada-de-serie (let desde ((n 1)) (cons n (delay (desde (+ n 1)))))))
        '(2 6 12 20))
(probar "B: la derivada de 5 + 3x + 4x^2"
        (primeros 4 (derivada-de-serie
                     (cons 5 (delay (cons 3 (delay (cons 4 (delay (letrec ((ceros (cons 0 (delay ceros)))) ceros)))))))))
        '(3 8 0 0))
(probar "B: para el primero, mira solo a1"
        (cabeza (derivada-de-serie (cons 1 (delay (cons 5 (delay (/ 1 0)))))))
        5)
(probar "la derivada de la integral, con una constante adelante, es la serie"
        (primeros 6 (derivada-de-serie
                     (cons 7 (delay (integral-de-serie
                                     (let desde ((n 1)) (cons (* n n) (delay (desde (+ n 1))))))))))
        '(1 4 9 16 25 36))
(probar "la integral de la derivada es la serie sin a0"
        (primeros 5 (integral-de-serie
                     (derivada-de-serie (let desde ((n 0)) (cons (/ 1 (+ n 2)) (delay (desde (+ n 1))))))))
        '(1/3 1/4 1/5 1/6 1/7))
