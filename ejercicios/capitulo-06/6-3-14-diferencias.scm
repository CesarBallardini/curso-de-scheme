; fuentes: ML-7.31, ML-7.33, ML-7.34
;;; propuesto
; Con combinar-flujos, sin recursión propia:
; A. restar-flujos: el flujo de las diferencias a0 - b0, a1 - b1, ...
;    (primeros 3 (restar-flujos (naturales-desde 10) (naturales-desde 1)))
;                                                ; ⇒ (9 9 9)
; B. primeras-diferencias: el flujo s1 - s0, s2 - s1, s3 - s2, ...
;    (primeros 4 (primeras-diferencias cuadrados))  ; ⇒ (1 3 5 7)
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

; Del ejemplo 6-3-flujos.
(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; Del ejercicio 6-3-06.
(define (combinar-flujos f a b)
  (cons (f (cabeza a) (cabeza b))
        (delay (combinar-flujos f (cola a) (cola b)))))

(define cuadrados
  (mapa-flujo (lambda (n) (* n n)) (naturales-desde 0)))

; firma: (flujo-de numero) (flujo-de numero) -> (flujo-de numero)
(define (restar-flujos a b)
  ...)

; firma: (flujo-de numero) -> (flujo-de numero)
(define (primeras-diferencias s)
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

(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

(define (combinar-flujos f a b)
  (cons (f (cabeza a) (cabeza b))
        (delay (combinar-flujos f (cola a) (cola b)))))

(define cuadrados
  (mapa-flujo (lambda (n) (* n n)) (naturales-desde 0)))

; A. Combinar con la resta, como sumar-flujos combina con la suma.
; firma: (flujo-de numero) (flujo-de numero) -> (flujo-de numero)
(define (restar-flujos a b)
  (combinar-flujos - a b))

; B. La cola de s, menos s: en la posición k quedan s(k+1) y s(k).
; firma: (flujo-de numero) -> (flujo-de numero)
(define (primeras-diferencias s)
  (restar-flujos (cola s) s))
;;; alternativa con-recursion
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

; Las dos con la recursión escrita a mano, como sumar-flujos.
(define (restar-flujos a b)
  (cons (- (cabeza a) (cabeza b))
        (delay (restar-flujos (cola a) (cola b)))))

(define (primeras-diferencias s)
  (cons (- (cabeza (cola s)) (cabeza s))
        (delay (primeras-diferencias (cola s)))))
;;; alternativa con-pares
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

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; emparejar-flujos, del ejemplo 6-3-turnos.
(define (emparejar-flujos a b)
  (cons (cons (cabeza a) (cabeza b))
        (delay (emparejar-flujos (cola a) (cola b)))))

; La fórmula de MacLennan: emparejar, y restar cada par.
(define (restar-flujos a b)
  (mapa-flujo (lambda (par) (- (car par) (cdr par)))
              (emparejar-flujos a b)))

(define (primeras-diferencias s)
  (restar-flujos (cola s) s))
;;; pruebas
(define cubos-de-prueba
  (let desde ((n 0))
    (cons (* n n n) (delay (desde (+ n 1))))))

(probar "A: cuadrados menos naturales"
        (primeros 5 (restar-flujos (let desde ((n 0)) (cons (* n n) (delay (desde (+ n 1)))))
                                   (let desde ((n 0)) (cons n (delay (desde (+ n 1)))))))
        '(0 0 2 6 12))
(probar "A: un flujo menos sí mismo"
        (primeros 4 (restar-flujos cubos-de-prueba cubos-de-prueba))
        '(0 0 0 0))
(probar "A: con racionales, lejos"
        (elemento (restar-flujos cubos-de-prueba
                                 (let desde ((n 0)) (cons (/ n 2) (delay (desde (+ n 1))))))
                  100)
        999950)
(probar "A: solo las cabezas, sin mirar las colas"
        (cabeza (restar-flujos (cons 5 (delay (/ 1 0))) (cons 2 (delay (/ 1 0)))))
        3)
(probar "B: las diferencias de los cubos"
        (primeros 5 (primeras-diferencias cubos-de-prueba))
        '(1 7 19 37 61))
(probar "B: las segundas diferencias de los cubos"
        (primeros 5 (primeras-diferencias (primeras-diferencias cubos-de-prueba)))
        '(6 12 18 24 30))
(probar "B: las terceras diferencias de los cubos son constantes"
        (primeros 4 (primeras-diferencias
                     (primeras-diferencias (primeras-diferencias cubos-de-prueba))))
        '(6 6 6 6))
(probar "B: las diferencias de los triangulares son los naturales desde 1"
        (primeros 6 (primeras-diferencias
                     (let desde ((n 0) (t 0))
                       (cons t (delay (desde (+ n 1) (+ t n 1)))))))
        '(1 2 3 4 5 6))
(probar "B: la primera diferencia mira solo los dos primeros"
        (cabeza (primeras-diferencias (cons 1 (delay (cons 4 (delay (/ 1 0)))))))
        3)
;;; contexto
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
; Del ejercicio 6-3-13.
(define (sumar-flujos a b)
  (cons (+ (cabeza a) (cabeza b))
        (delay (sumar-flujos (cola a) (cola b)))))
(define (sumas-parciales s)
  (letrec ((sumas (cons (cabeza s)
                        (delay (sumar-flujos sumas (cola s))))))
    sumas))
; Un flujo que repite 4, 7, 1 y 9.
(define numeros
  (cons 4 (delay (cons 7 (delay (cons 1 (delay (cons 9 (delay numeros)))))))))
(define parciales
  (sumas-parciales numeros))
;;; predecir
(primeros 6 parciales)                          ; ⇒ (4 11 12 21 25 32)
; Las sumas de 4, 7, 1, 9, 4, 7: 4, 4 + 7, 11 + 1, 12 + 9, 21 + 4, 25 + 7.
(- (elemento parciales 1) (elemento parciales 0))   ; ⇒ 7
; La suma 1 es la suma 0 más el elemento 1 de numeros: la resta deja el elemento 1.
(- (elemento parciales 3) (elemento parciales 2))   ; ⇒ 9
; Lo mismo con la suma 3 y la 2: queda el elemento 3 de numeros.
(- (elemento parciales 40) (elemento parciales 39)) ; ⇒ 4
; Sin sumar 40 números: la diferencia es el elemento 40 de numeros, y 40 es múltiplo de 4, así que es el 4 de la posición 0.
(elemento parciales 0)                          ; ⇒ 4
; La suma 0 no tiene una anterior: es el elemento 0. Por eso las diferencias de las sumas empiezan en el elemento 1.
;;; escribir
; ? Los primeros 5 elementos de las primeras diferencias de parciales,
;   escritos con primeros, cola y numeros, sin restar.
(primeros 5 (cola numeros))
; La diferencia k de parciales es el elemento k + 1 de numeros: las primeras diferencias de las sumas parciales son la cola del flujo. Es la identidad que pide MacLennan.
