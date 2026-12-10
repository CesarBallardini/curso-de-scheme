; fuentes: PY-fa19-lab12.partial-sums, ST98-PS8-T5, ML-7.32, ML-7.73, 61A-H11.1d
;;; propuesto
; A. sumas-parciales: el flujo s0, s0 + s1, s0 + s1 + s2, ... de las
;    sumas de los primeros elementos de s.
;    (primeros 5 (sumas-parciales (naturales-desde 1)))   ; ⇒ (1 3 6 10 15)
; B. acumulados-por-la-izquierda: el flujo inicial, (f inicial s0),
;    (f (f inicial s0) s1), ..., de los valores intermedios de plegar s
;    por la izquierda. f recibe lo acumulado primero, como en
;    plegar-izquierda.
;    (primeros 5 (acumulados-por-la-izquierda * 1 (naturales-desde 1)))
;                                                         ; ⇒ (1 1 2 6 24)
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

; Del ejemplo 6-3-implicitos.
(define (sumar-flujos a b)
  (cons (+ (cabeza a) (cabeza b))
        (delay (sumar-flujos (cola a) (cola b)))))

; firma: (flujo-de numero) -> (flujo-de numero)
(define (sumas-parciales s)
  ...)

; firma: (b a -> b) b (flujo-de a) -> (flujo-de b)
(define (acumulados-por-la-izquierda f inicial s)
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

(define (sumar-flujos a b)
  (cons (+ (cabeza a) (cabeza b))
        (delay (sumar-flujos (cola a) (cola b)))))

; A. La suma k + 1 es la suma k más el elemento k + 1: las sumas, a
; partir de sí mismas, son la primera, y después la suma de las sumas
; con la cola de s.
; firma: (flujo-de numero) -> (flujo-de numero)
(define (sumas-parciales s)
  (letrec ((sumas (cons (cabeza s)
                        (delay (sumar-flujos sumas (cola s))))))
    sumas))

; B. Lo acumulado hasta ahora es el primero; el resto son los acumulados
; desde (f inicial s0), sobre la cola de s.
; firma: (b a -> b) b (flujo-de a) -> (flujo-de b)
(define (acumulados-por-la-izquierda f inicial s)
  (cons inicial
        (delay (acumulados-por-la-izquierda f (f inicial (cabeza s)) (cola s)))))
;;; alternativa con-acumulados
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

(define (acumulados-por-la-izquierda f inicial s)
  (cons inicial
        (delay (acumulados-por-la-izquierda f (f inicial (cabeza s)) (cola s)))))

; Los acumulados de la suma desde 0 son 0, s0, s0 + s1, ...: las sumas
; parciales, con un 0 delante.
(define (sumas-parciales s)
  (cola (acumulados-por-la-izquierda + 0 s)))
;;; alternativa con-generador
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

; Un generador que lleva lo sumado como argumento, como suma-desde de
; la sección 3.7.
(define (sumas-parciales s)
  (let desde ((sumado (cabeza s)) (resto s))
    (cons sumado (delay (desde (+ sumado (cabeza (cola resto))) (cola resto))))))

(define (acumulados-por-la-izquierda f inicial s)
  (let desde ((acumulado inicial) (resto s))
    (cons acumulado (delay (desde (f acumulado (cabeza resto)) (cola resto))))))
;;; pruebas
(define naturales-de-prueba
  (let desde ((n 0))
    (cons n (delay (desde (+ n 1))))))

(probar "A: los números triangulares"
        (primeros 8 (sumas-parciales naturales-de-prueba))
        '(0 1 3 6 10 15 21 28))
(probar "A: la suma de 0 a 500"
        (elemento (sumas-parciales naturales-de-prueba) 500)
        125250)
(probar "A: las sumas de los impares son los cuadrados"
        (primeros 6 (sumas-parciales (let desde ((n 1))
                                       (cons n (delay (desde (+ n 2)))))))
        '(1 4 9 16 25 36))
(probar "A: con racionales"
        (primeros 4 (sumas-parciales (let desde ((d 2))
                                       (cons (/ 1 d) (delay (desde (* 2 d)))))))
        '(1/2 3/4 7/8 15/16))
(probar "A: no se calcula el elemento 5, que nadie pide"
        (elemento (sumas-parciales (let desde ((n 0))
                                     (cons (/ 60 (- 5 n)) (delay (desde (+ n 1))))))
                  3)
        77)
(probar "B: los factoriales"
        (primeros 7 (acumulados-por-la-izquierda * 1 (cola naturales-de-prueba)))
        '(1 1 2 6 24 120 720))
(probar "B: lo acumulado va primero"
        (primeros 4 (acumulados-por-la-izquierda (lambda (l x) (cons x l)) '() naturales-de-prueba))
        '(() (0) (1 0) (2 1 0)))
(probar "B: el máximo hasta cada posición"
        (primeros 6 (acumulados-por-la-izquierda
                     max 0
                     (letrec ((vuelta (cons 3 (delay (cons 1 (delay (cons 4 (delay vuelta))))))))
                       vuelta)))
        '(0 3 3 4 4 4))
(probar "B: el primero es inicial, sin aplicar f"
        (cabeza (acumulados-por-la-izquierda (lambda (a x) (/ a 0)) 5 naturales-de-prueba))
        5)
(probar "A y B: las sumas parciales son los acumulados de la suma, sin el 0"
        (equal? (primeros 10 (sumas-parciales naturales-de-prueba))
                (cdr (primeros 11 (acumulados-por-la-izquierda + 0 naturales-de-prueba))))
        #t)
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
(define (sumar-flujos a b)
  (cons (+ (cabeza a) (cabeza b))
        (delay (sumar-flujos (cola a) (cola b)))))
(define (multiplicar-flujos a b)
  (cons (* (cabeza a) (cabeza b))
        (delay (multiplicar-flujos (cola a) (cola b)))))
;;; predecir
(define tres
  (cons 3 (delay (multiplicar-flujos tres tres))))
(primeros 4 tres)                       ; ⇒ (3 9 81 6561)
; El primero es 3, y cada uno es el anterior por sí mismo: el cuadrado del anterior. 3, 9, 81, 6561.
(define escalera
  (cons 1 (delay (sumar-flujos escalera (naturales-desde 1)))))
(primeros 6 escalera)                   ; ⇒ (1 2 4 7 11 16)
; El elemento k + 1 es el elemento k más k + 1: 1, 1 + 1, 2 + 2, 4 + 3, 7 + 4, 11 + 5. Cada escalón es uno más alto que el anterior.
(elemento escalera 10)                  ; ⇒ 56
; Es 1 más la suma de 1 a 10: 1 + 55. En general, el elemento k es 1 + k(k + 1)/2.
(define producto
  (cons 1 (delay (cons 2 (delay (multiplicar-flujos producto (cola producto)))))))
(primeros 7 producto)                   ; ⇒ (1 2 2 4 8 32 256)
; Cada uno es el producto de los dos anteriores, como Fibonacci con un producto: 1 · 2, 2 · 2, 2 · 4, 4 · 8, 8 · 32. Los exponentes de 2 son los números de Fibonacci: 0, 1, 1, 2, 3, 5, 8.
(cdr producto)                          ; ⇒ promesa
; El cdr de un flujo es la promesa de su cola, aunque ya se haya cumplido.
