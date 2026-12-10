; fuentes: FT98-Q2-3, ML-7-ej6, ML-7.70
;;; propuesto
; Definir cada flujo a partir de sí mismo, con sumar-flujos o
; multiplicar-flujos, como los naturales y los factoriales de la sección.
; A. fibonacci: 0, 1, y después cada elemento es la suma de los dos
;    anteriores.
;    (primeros 8 fibonacci)            ; ⇒ (0 1 1 2 3 5 8 13)
; B. dobles-factoriales: el elemento k es el doble factorial de k,
;    k!! = k · (k - 2) · (k - 4) · ..., hasta 2 o 1, con 0!! = 1!! = 1.
;    Cada uno es el de dos posiciones antes por su propia posición.
;    (primeros 8 dobles-factoriales)   ; ⇒ (1 1 2 3 8 15 48 105)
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

; firma: (flujo-de natural)
(define fibonacci
  ...)

; firma: (flujo-de natural-positivo)
(define dobles-factoriales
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

(define (multiplicar-flujos a b)
  (cons (* (cabeza a) (cabeza b))
        (delay (multiplicar-flujos (cola a) (cola b)))))

; 0, 1, y la suma de la sucesión con su cola: el elemento k + 2 es el k
; más el k + 1.
(define fibonacci
  (cons 0 (delay (cons 1 (delay (sumar-flujos fibonacci (cola fibonacci)))))))

; 1, 1, y el producto de la sucesión por los naturales desde 2: el
; elemento k + 2 es el k por k + 2.
(define dobles-factoriales
  (cons 1 (delay (cons 1 (delay (multiplicar-flujos dobles-factoriales
                                                    (naturales-desde 2)))))))
;;; alternativa con-generadores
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

; Un generador que lleva los dos últimos elementos como argumentos, en
; lugar de leerlos del propio flujo.
(define fibonacci
  (let desde ((a 0) (b 1))
    (cons a (delay (desde b (+ a b))))))

; a es (k - 2)!! y b es (k - 1)!!: el que sigue a b es k · a.
(define dobles-factoriales
  (let desde ((k 2) (a 1) (b 1))
    (cons a (delay (desde (+ k 1) b (* k a))))))
;;; pruebas
(probar "los primeros de Fibonacci"
        (primeros 12 fibonacci)
        '(0 1 1 2 3 5 8 13 21 34 55 89))
(probar "Fibonacci en la posición 100"
        (elemento fibonacci 100)
        354224848179261915075)
(probar "cada uno es la suma de los dos anteriores"
        (- (elemento fibonacci 60) (elemento fibonacci 59) (elemento fibonacci 58))
        0)
(probar "los primeros dobles factoriales"
        (primeros 10 dobles-factoriales)
        '(1 1 2 3 8 15 48 105 384 945))
(probar "el doble factorial de 20"
        (elemento dobles-factoriales 20)
        3715891200)
(probar "el de 21: el producto de los impares hasta 21"
        (elemento dobles-factoriales 21)
        13749310575)
(probar "k!! por (k - 1)!! es k!"
        (* (elemento dobles-factoriales 12) (elemento dobles-factoriales 11))
        479001600)
