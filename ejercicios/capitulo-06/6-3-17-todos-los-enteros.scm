; fuentes: 61A-MT3-3.P7
;;; propuesto
; A. intercalar-flujos: el flujo del primero de a, el primero de b, el
;    segundo de a, el segundo de b, ... Los dos son infinitos.
;    (primeros 5 (intercalar-flujos (naturales-desde 1) (naturales-desde 100)))
;                                              ; ⇒ (1 100 2 101 3)
; B. enteros: el flujo de todos los enteros, cada uno una sola vez,
;    empezando por 0 y con cada positivo antes que su opuesto.
;    (primeros 5 enteros)                      ; ⇒ (0 1 -1 2 -2)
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

; firma: (flujo-de a) (flujo-de a) -> (flujo-de a)
(define (intercalar-flujos a b)
  ...)

; firma: (flujo-de entero)
(define enteros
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

; A. El primero de a, y después el intercalado de b con el resto de a:
; los dos flujos cambian de lugar en cada paso.
; firma: (flujo-de a) (flujo-de a) -> (flujo-de a)
(define (intercalar-flujos a b)
  (cons (cabeza a)
        (delay (intercalar-flujos b (cola a)))))

; B. 0, y después los positivos intercalados con sus opuestos.
; firma: (flujo-de entero)
(define enteros
  (cons 0 (delay (intercalar-flujos (naturales-desde 1)
                                    (mapa-flujo - (naturales-desde 1))))))
;;; alternativa de-a-dos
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

; A. Dos pares por paso: el primero de a y el primero de b, y después
; el intercalado de los dos restos, sin cambiar de lugar.
(define (intercalar-flujos a b)
  (cons (cabeza a)
        (delay (cons (cabeza b)
                     (delay (intercalar-flujos (cola a) (cola b)))))))

; B. Un generador: después de un n positivo viene -n; después de 0 o de
; un negativo, su opuesto más 1.
(define enteros
  (let desde ((n 0))
    (cons n (delay (desde (if (> n 0) (- n) (+ (- n) 1)))))))
;;; pruebas
(define pares-de-prueba
  (let desde ((n 0))
    (cons n (delay (desde (+ n 2))))))
(define letras-de-prueba
  (letrec ((letras (cons 'a (delay (cons 'b (delay (cons 'c (delay letras))))))))
    letras))

(probar "A: números y letras"
        (primeros 8 (intercalar-flujos pares-de-prueba letras-de-prueba))
        '(0 a 2 b 4 c 6 a))
(probar "A: el orden de los argumentos importa"
        (primeros 4 (intercalar-flujos letras-de-prueba pares-de-prueba))
        '(a 0 b 2))
(probar "A: un flujo intercalado consigo mismo repite cada elemento"
        (primeros 6 (intercalar-flujos pares-de-prueba pares-de-prueba))
        '(0 0 2 2 4 4))
(probar "A: lejos, en una posición impar"
        (elemento (intercalar-flujos pares-de-prueba letras-de-prueba) 101)
        'c)
(probar "A: el primero, sin mirar las colas"
        (cabeza (intercalar-flujos (cons 'a (delay (/ 1 0))) (cons 'b (delay (/ 1 0)))))
        'a)
(probar "B: los primeros enteros"
        (primeros 9 enteros)
        '(0 1 -1 2 -2 3 -3 4 -4))
(probar "B: el 100 y el -100"
        (list (elemento enteros 199) (elemento enteros 200))
        '(100 -100))
(probar "B: el -37 está en la posición 74"
        (elemento enteros 74)
        -37)
(probar "B: los primeros 41 suman 0: cada positivo está con su opuesto"
        (apply + (primeros 41 enteros))
        0)
