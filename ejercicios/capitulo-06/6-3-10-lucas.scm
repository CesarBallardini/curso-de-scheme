; fuentes: UNAM-P5-H
;;; propuesto
; lucas: la sucesión de Lucas, 2, 1, y después cada elemento es la suma
; de los dos anteriores. Definirla a partir de sí misma, con
; sumar-flujos, como fibonacci en el ejercicio 6-3-02.
;    (primeros 6 lucas)                 ; ⇒ (2 1 3 4 7 11)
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

; sumar-flujos, del ejemplo 6-3-implicitos.
(define (sumar-flujos a b)
  (cons (+ (cabeza a) (cabeza b))
        (delay (sumar-flujos (cola a) (cola b)))))

; firma: (flujo-de natural)
(define lucas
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

(define (sumar-flujos a b)
  (cons (+ (cabeza a) (cabeza b))
        (delay (sumar-flujos (cola a) (cola b)))))

; 2, 1, y la suma de la sucesión con su cola: el elemento k + 2 es el k
; más el k + 1. Lo mismo que fibonacci, con otros dos primeros.
(define lucas
  (cons 2 (delay (cons 1 (delay (sumar-flujos lucas (cola lucas)))))))
;;; alternativa generador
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

; Un generador que lleva los dos últimos elementos como argumentos.
(define lucas
  (let desde ((a 2) (b 1))
    (cons a (delay (desde b (+ a b))))))
;;; alternativa desde-fibonacci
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

(define (sumar-flujos a b)
  (cons (+ (cabeza a) (cabeza b))
        (delay (sumar-flujos (cola a) (cola b)))))

; fibonacci, del ejercicio 6-3-02.
(define fibonacci
  (cons 0 (delay (cons 1 (delay (sumar-flujos fibonacci (cola fibonacci)))))))

; Desde la posición 1, cada número de Lucas es la suma de los dos
; números de Fibonacci vecinos de su posición: L(k) = F(k - 1) + F(k + 1).
(define lucas
  (cons 2 (delay (sumar-flujos fibonacci (cola (cola fibonacci))))))
;;; pruebas
(probar "los primeros de Lucas"
        (primeros 10 lucas)
        '(2 1 3 4 7 11 18 29 47 76))
(probar "Lucas en la posición 50"
        (elemento lucas 50)
        28143753123)
(probar "Lucas en la posición 100"
        (elemento lucas 100)
        792070839848372253127)
(probar "cada uno es la suma de los dos anteriores"
        (- (elemento lucas 60) (elemento lucas 59) (elemento lucas 58))
        0)
(probar "el de la posición 20 es el cuadrado del de la 10, menos 2"
        (- (* (elemento lucas 10) (elemento lucas 10)) 2)
        (elemento lucas 20))
