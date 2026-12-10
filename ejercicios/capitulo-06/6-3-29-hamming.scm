; fuentes: 61A-H11.1e, ML-7-ej8, ML-7.68, ML-7.55
;;; propuesto
; A. mezclar-flujos: la mezcla ordenada de dos flujos crecientes, sin
;    repetidos. Si las dos cabezas son iguales, va una sola vez.
; B. numeros-de-hamming: los naturales positivos que no tienen otros
;    factores primos que 2, 3 y 5, en orden creciente y sin repetidos,
;    definidos a partir de sí mismos: 1, y después la mezcla de los dobles,
;    los triples y los quíntuplos de los propios números de Hamming.
;    (primeros 10 numeros-de-hamming)  ; ⇒ (1 2 3 4 5 6 8 9 10 12)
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

; escalar-flujo, del ejercicio 6-3-06.
; firma: numero (flujo-de numero) -> (flujo-de numero)
(define (escalar-flujo k s)
  (cons (* k (cabeza s))
        (delay (escalar-flujo k (cola s)))))

; firma: (flujo-de numero) (flujo-de numero) -> (flujo-de numero)
(define (mezclar-flujos a b)
  ...)

; firma: (flujo-de natural-positivo)
(define numeros-de-hamming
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

(define (escalar-flujo k s)
  (cons (* k (cabeza s))
        (delay (escalar-flujo k (cola s)))))

; La menor de las dos cabezas va primero; la que se usó avanza. Si son
; iguales, avanzan las dos, para no repetirla.
; firma: (flujo-de numero) (flujo-de numero) -> (flujo-de numero)
(define (mezclar-flujos a b)
  (cond ((< (cabeza a) (cabeza b))
         (cons (cabeza a) (delay (mezclar-flujos (cola a) b))))
        ((> (cabeza a) (cabeza b))
         (cons (cabeza b) (delay (mezclar-flujos a (cola b)))))
        (else
         (cons (cabeza a) (delay (mezclar-flujos (cola a) (cola b)))))))

; 1, y la mezcla de los dobles, los triples y los quíntuplos.
; firma: (flujo-de natural-positivo)
(define numeros-de-hamming
  (cons 1 (delay (mezclar-flujos (escalar-flujo 2 numeros-de-hamming)
                                 (mezclar-flujos (escalar-flujo 3 numeros-de-hamming)
                                                 (escalar-flujo 5 numeros-de-hamming))))))
;;; alternativa tres-flujos-con-nombre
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

(define (escalar-flujo k s)
  (cons (* k (cabeza s))
        (delay (escalar-flujo k (cola s)))))

; La comparación, una sola vez: el menor, y qué flujos avanzan.
(define (mezclar-flujos a b)
  (let ((x (cabeza a))
        (y (cabeza b)))
    (cons (min x y)
          (delay (mezclar-flujos (if (<= x y) (cola a) a)
                                 (if (<= y x) (cola b) b))))))

; Los tres flujos de múltiplos con nombre, como en MacLennan. Se
; definen después de numeros-de-hamming, que ya tiene su cabeza: la
; promesa de su cola los nombra, pero no los usa hasta que se la fuerza.
(define numeros-de-hamming
  (cons 1 (delay (mezclar-flujos dobles (mezclar-flujos triples quintuplos)))))

(define dobles
  (escalar-flujo 2 numeros-de-hamming))

(define triples
  (escalar-flujo 3 numeros-de-hamming))

(define quintuplos
  (escalar-flujo 5 numeros-de-hamming))
;;; pruebas
(probar "mezcla de los pares y los múltiplos de 3, sin repetir el 6"
        (primeros 9 (mezclar-flujos (let desde ((n 0)) (cons n (delay (desde (+ n 2)))))
                                    (let desde ((n 0)) (cons n (delay (desde (+ n 3)))))))
        '(0 2 3 4 6 8 9 10 12))
(probar "mezcla de dos flujos sin elementos comunes"
        (primeros 6 (mezclar-flujos (let desde ((n 1)) (cons n (delay (desde (+ n 2)))))
                                    (let desde ((n 10)) (cons n (delay (desde (+ n 10)))))))
        '(1 3 5 7 9 10))
(probar "la mezcla no fuerza ninguna cola para dar su cabeza"
        (cabeza (mezclar-flujos (cons 4 (delay (/ 1 0))) (cons 4 (delay (/ 1 0)))))
        4)
(probar "un flujo mezclado consigo mismo queda igual"
        (let ((impares (let desde ((n 1)) (cons n (delay (desde (+ n 2)))))))
          (primeros 5 (mezclar-flujos impares impares)))
        '(1 3 5 7 9))
(probar "los primeros números de Hamming"
        (primeros 20 numeros-de-hamming)
        '(1 2 3 4 5 6 8 9 10 12 15 16 18 20 24 25 27 30 32 36))
(probar "el número de Hamming de la posición 100"
        (elemento numeros-de-hamming 100)
        1600)
(probar "el de la posición 400"
        (elemento numeros-de-hamming 400)
        312500)
(probar "crecientes: cada uno es mayor que el anterior, hasta la posición 300"
        (let creciente? ((s numeros-de-hamming) (k 0))
          (cond ((= k 300) #t)
                ((< (cabeza s) (cabeza (cola s))) (creciente? (cola s) (+ k 1)))
                (else #f)))
        #t)
;;; contexto
; filtrar-flujo, del ejercicio 6-3-07, y escalar-flujo, del 6-3-06.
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
(define (filtrar-flujo p s)
  (if (p (cabeza s))
      (cons (cabeza s) (delay (filtrar-flujo p (cola s))))
      (filtrar-flujo p (cola s))))
(define (escalar-flujo k s)
  (cons (* k (cabeza s))
        (delay (escalar-flujo k (cola s)))))
; de-hamming?: si n, sin sus factores 2, 3 y 5, se queda en 1.
(define (de-hamming? n)
  (let sin-factores ((n n) (factores '(2 3 5)))
    (cond ((null? factores) (= n 1))
          ((= 0 (remainder n (car factores)))
           (sin-factores (quotient n (car factores)) factores))
          (else (sin-factores n (cdr factores))))))
; Los números de Hamming de la manera lenta: probando cada natural.
(define hamming-lento
  (filtrar-flujo de-hamming? (naturales-desde 1)))
;;; predecir
(primeros 10 hamming-lento)                     ; ⇒ (1 2 3 4 5 6 8 9 10 12)
; El filtro salta 7, que tiene el factor 7, y 11, que es primo.
(define triples (escalar-flujo 3 hamming-lento))
(primeros 6 triples)                            ; ⇒ (3 6 9 12 15 18)
; Los triples de 1, 2, 3, 4, 5 y 6. Es el H3 de MacLennan: 3, y después el triple de cada número de Hamming.
(cdr triples)                                   ; ⇒ promesa
; Armar triples calculó solo su cabeza, el triple de 1; el resto está prometido.
(elemento hamming-lento 6)                      ; ⇒ 8
(elemento triples 6)                            ; ⇒ 24
; El elemento k de los triples necesita el elemento k de los números de Hamming, y nada más: aquí, 3 · 8.
(elemento triples 9)                            ; ⇒ 36
; 3 · 12: el 33 = 3 · 11 no está, porque 11 no es de Hamming.
(memv 21 (primeros 8 triples))                  ; ⇒ #f
; 21 = 3 · 7, y 7 no es de Hamming.
(memv 30 (primeros 9 triples))                  ; ⇒ (30)
; 30 = 3 · 10, el triple del elemento 8: el último de los primeros 9 triples.
(elemento hamming-lento 19)                     ; ⇒ 36
; Entre 30 y 36 el filtro prueba 31, 32, 33, 34 y 35, y solo 32 = 2⁵ pasa.
