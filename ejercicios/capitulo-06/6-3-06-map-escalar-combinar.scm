; fuentes: PY-fa19-disc11.map-stream, PY-fa17-hw11.scale-stream, PY-fa19-disc11.combine-with, 61A-H11.1a, ML-7.30
;;; propuesto
; A. escalar-flujo: cada elemento de s multiplicado por k.
;    combinar-flujos: el flujo de los (f x y), con x e y en la misma
;    posición de a y de b.
;    Con combinar-flujos, en una línea cada una: sumar-flujos y
;    emparejar-flujos (el flujo de los pares (x . y)).
; B. mapa-flujos: como mapa-flujo, pero con cualquier cantidad de flujos;
;    f recibe un elemento de cada uno.
;    (primeros 3 (mapa-flujos + unos naturales naturales))  ; ⇒ (1 3 5)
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

; firma: numero (flujo-de numero) -> (flujo-de numero)
(define (escalar-flujo k s)
  ...)

; firma: (a b -> c) (flujo-de a) (flujo-de b) -> (flujo-de c)
(define (combinar-flujos f a b)
  ...)

; firma: (flujo-de numero) (flujo-de numero) -> (flujo-de numero)
(define (sumar-flujos a b)
  ...)

; firma: (flujo-de a) (flujo-de b) -> (flujo-de (par-de a b))
(define (emparejar-flujos a b)
  ...)

; firma: (a ... -> b) (flujo-de a) ... -> (flujo-de b)
(define (mapa-flujos f . flujos)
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

; Un mapa: multiplicar por k a cada elemento.
(define (escalar-flujo k s)
  (mapa-flujo (lambda (x) (* k x)) s))

; Como sumar-flujos del ejemplo 6-3-implicitos, con f en lugar de +.
(define (combinar-flujos f a b)
  (cons (f (cabeza a) (cabeza b))
        (delay (combinar-flujos f (cola a) (cola b)))))

(define (sumar-flujos a b)
  (combinar-flujos + a b))

(define (emparejar-flujos a b)
  (combinar-flujos cons a b))

; f aplicada a las cabezas de todos los flujos, y la promesa del mapa
; sobre todas las colas.
(define (mapa-flujos f . flujos)
  (cons (apply f (map cabeza flujos))
        (delay (apply mapa-flujos f (map cola flujos)))))
;;; alternativa recursivas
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

; escalar-flujo con su propia recursión, sin mapa-flujo.
(define (escalar-flujo k s)
  (cons (* k (cabeza s))
        (delay (escalar-flujo k (cola s)))))

(define (combinar-flujos f a b)
  (cons (f (cabeza a) (cabeza b))
        (delay (combinar-flujos f (cola a) (cola b)))))

(define (sumar-flujos a b)
  (combinar-flujos + a b))

(define (emparejar-flujos a b)
  (combinar-flujos cons a b))

; mapa-flujos con un ayudante que recibe la lista de flujos, para no
; usar apply en la llamada recursiva.
(define (mapa-flujos f . flujos)
  (let mapa ((flujos flujos))
    (cons (apply f (map cabeza flujos))
          (delay (mapa (map cola flujos))))))
;;; alternativa desde-mapa-flujos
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

; Primero la más general; las otras son casos suyos.
(define (mapa-flujos f . flujos)
  (cons (apply f (map cabeza flujos))
        (delay (apply mapa-flujos f (map cola flujos)))))

(define (escalar-flujo k s)
  (mapa-flujos (lambda (x) (* k x)) s))

(define (combinar-flujos f a b)
  (mapa-flujos f a b))

(define (sumar-flujos a b)
  (mapa-flujos + a b))

(define (emparejar-flujos a b)
  (mapa-flujos cons a b))
;;; pruebas
(probar "escalar los naturales por 3"
        (primeros 5 (escalar-flujo 3 (let desde ((n 0)) (cons n (delay (desde (+ n 1)))))))
        '(0 3 6 9 12))
(probar "escalar los unos por un racional"
        (primeros 3 (escalar-flujo 1/2 (letrec ((unos (cons 1 (delay unos)))) unos)))
        '(1/2 1/2 1/2))
(probar "escalar no mira la cola"
        (cabeza (escalar-flujo 2 (cons 5 (delay (/ 1 0)))))
        10)
(probar "combinar con *: los cuadrados"
        (let ((naturales (let desde ((n 0)) (cons n (delay (desde (+ n 1)))))))
          (primeros 6 (combinar-flujos * naturales naturales)))
        '(0 1 4 9 16 25))
(probar "combinar con list, que no da números"
        (primeros 3 (combinar-flujos list
                                     (let desde ((n 0)) (cons n (delay (desde (+ n 1)))))
                                     (let desde ((n 10)) (cons n (delay (desde (- n 1)))))))
        '((0 10) (1 9) (2 8)))
(probar "combinar no mira las colas"
        (cabeza (combinar-flujos - (cons 9 (delay (/ 1 0))) (cons 4 (delay (car '())))))
        5)
(probar "sumar los naturales consigo mismos"
        (let ((naturales (let desde ((n 0)) (cons n (delay (desde (+ n 1)))))))
          (primeros 5 (sumar-flujos naturales naturales)))
        '(0 2 4 6 8))
(probar "Fibonacci a partir de sí mismo, con sumar-flujos"
        (letrec ((fib (cons 0 (delay (cons 1 (delay (sumar-flujos fib (cola fib))))))))
          (elemento fib 30))
        832040)
(probar "emparejar símbolos con naturales"
        (letrec ((si-no (cons 'si (delay (cons 'no (delay si-no))))))
          (primeros 4 (emparejar-flujos si-no (let desde ((n 0)) (cons n (delay (desde (+ n 1))))))))
        '((si . 0) (no . 1) (si . 2) (no . 3)))
(probar "el elemento 20 de los pares emparejados"
        (let ((naturales (let desde ((n 0)) (cons n (delay (desde (+ n 1)))))))
          (elemento (emparejar-flujos naturales (escalar-flujo 2 naturales)) 20))
        '(20 . 40))
(probar "mapa-flujos con tres flujos"
        (let ((naturales (let desde ((n 0)) (cons n (delay (desde (+ n 1)))))))
          (primeros 4 (mapa-flujos + naturales naturales naturales)))
        '(0 3 6 9))
(probar "mapa-flujos con un solo flujo es mapa-flujo"
        (primeros 3 (mapa-flujos - (let desde ((n 1)) (cons n (delay (desde (+ n 1)))))))
        '(-1 -2 -3))
(probar "mapa-flujos con list arma las columnas"
        (letrec ((unos (cons 1 (delay unos))))
          (primeros 2 (mapa-flujos list
                                   (let desde ((n 0)) (cons n (delay (desde (+ n 1)))))
                                   unos
                                   (let desde ((n 5)) (cons n (delay (desde (+ n 5))))))))
        '((0 1 5) (1 1 10)))
(probar "mapa-flujos no mira las colas"
        (cabeza (mapa-flujos * (cons 2 (delay (/ 1 0))) (cons 3 (delay (/ 1 0))) (cons 7 (delay (/ 1 0)))))
        42)
