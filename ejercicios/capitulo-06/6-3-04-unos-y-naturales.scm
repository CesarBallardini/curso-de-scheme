; fuentes: ST98-PS8-T2, MITP-ps9-L1, FT98-PS5-L1, PY-fa19-disc11.naturals, PY-fa19-hw09.multiples-of-three
;;; propuesto
; A. naturales-desde: el flujo n, n + 1, n + 2, ...
;    (primeros 4 (naturales-desde 7))      ; ⇒ (7 8 9 10)
; B. Con mapa-flujo sobre los naturales desde 0 o desde 1:
;    pares, los pares positivos: 2, 4, 6, ...
;    potencias-de-2: 1, 2, 4, 8, ...
;    multiplos-de-3, los múltiplos positivos de 3: 3, 6, 9, ...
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

; firma: entero -> (flujo-de entero)
(define (naturales-desde n)
  ...)

; firma: (flujo-de natural-positivo)
(define pares
  ...)

; firma: (flujo-de natural-positivo)
(define potencias-de-2
  ...)

; firma: (flujo-de natural-positivo)
(define multiplos-de-3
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

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; n, y la promesa de los naturales desde n + 1.
(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

; El elemento k de cada flujo es una función de k.
(define pares
  (mapa-flujo (lambda (k) (* 2 k)) (naturales-desde 1)))

(define potencias-de-2
  (mapa-flujo (lambda (k) (expt 2 k)) (naturales-desde 0)))

(define multiplos-de-3
  (mapa-flujo (lambda (k) (* 3 k)) (naturales-desde 1)))
;;; alternativa generadores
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

; Cada flujo es un generador que lleva su elemento actual como argumento
; y promete el que sigue.
(define pares
  (let desde ((p 2))
    (cons p (delay (desde (+ p 2))))))

(define potencias-de-2
  (let desde ((p 1))
    (cons p (delay (desde (* 2 p))))))

(define multiplos-de-3
  (let desde ((m 3))
    (cons m (delay (desde (+ m 3))))))
;;; alternativa a-partir-de-si-mismos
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

(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

; El primero, y después el mapa sobre el propio flujo: cada elemento sale
; del anterior.
(define pares
  (cons 2 (delay (mapa-flujo (lambda (x) (+ x 2)) pares))))

(define potencias-de-2
  (cons 1 (delay (mapa-flujo (lambda (x) (* 2 x)) potencias-de-2))))

(define multiplos-de-3
  (cons 3 (delay (mapa-flujo (lambda (x) (+ x 3)) multiplos-de-3))))
;;; pruebas
(probar "los naturales desde 10"
        (primeros 6 (naturales-desde 10))
        '(10 11 12 13 14 15))
(probar "los naturales desde un negativo"
        (primeros 4 (naturales-desde -2))
        '(-2 -1 0 1))
(probar "el elemento 50 de los naturales desde 3"
        (elemento (naturales-desde 3) 50)
        53)
(probar "los primeros pares"
        (primeros 6 pares)
        '(2 4 6 8 10 12))
(probar "el centésimo par"
        (elemento pares 99)
        200)
(probar "las primeras potencias de 2"
        (primeros 9 potencias-de-2)
        '(1 2 4 8 16 32 64 128 256))
(probar "2 a la 40"
        (elemento potencias-de-2 40)
        1099511627776)
(probar "los primeros múltiplos de 3"
        (primeros 5 multiplos-de-3)
        '(3 6 9 12 15))
(probar "los veinte primeros múltiplos de 3 tienen resto 0"
        (map (lambda (m) (remainder m 3)) (primeros 20 multiplos-de-3))
        '(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0))
(probar "el múltiplo de 3 número 200"
        (elemento multiplos-de-3 199)
        600)
