; fuentes: UCO-P4-E1, CA-11.14
;;; propuesto
; Solo se lee el vector: no se modifica.
; A. modulo de un vector de números: la raíz de la suma de sus cuadrados.
; (modulo-de #(3 4)) ; ⇒ 5.0
(define (modulo-de v)
  ...)
; B. mayor-de-vector: el mayor elemento de un vector no vacío de números,
; recorrido por índices con un let con nombre.
; (mayor-de-vector #(3 9 4)) ; ⇒ 9
(define (mayor-de-vector v)
  ...)
;;; solucion
(define (modulo-de v)
  (sqrt (apply + (map (lambda (x) (* x x)) (vector->list v)))))
(define (mayor-de-vector v)
  (let buscar ((indice 1) (mayor (vector-ref v 0)))
    (cond ((= indice (vector-length v)) mayor)
          ((> (vector-ref v indice) mayor) (buscar (+ indice 1) (vector-ref v indice)))
          (else (buscar (+ indice 1) mayor)))))
;;; alternativa con-lista
(define (modulo-de v)
  (sqrt (apply + (map (lambda (x) (* x x)) (vector->list v)))))
(define (mayor-de-vector v)
  (apply max (vector->list v)))
;;; pruebas
(probar-aprox "A: (modulo-de #(3 4))" (modulo-de #(3 4)) 5 1e-9)
(probar-aprox "A: (modulo-de #(1 1 1 1))" (modulo-de #(1 1 1 1)) 2 1e-9)
(probar-aprox "A: (modulo-de #(0 0 0))" (modulo-de #(0 0 0)) 0 1e-9)
(probar-aprox "A: (modulo-de #(1 2 2))" (modulo-de #(1 2 2)) 3 1e-9)
(probar "B: (mayor-de-vector #(3 9 4))" (mayor-de-vector #(3 9 4)) 9)
(probar "B: (mayor-de-vector #(7))" (mayor-de-vector #(7)) 7)
(probar "B: (mayor-de-vector #(-5 -2 -9))" (mayor-de-vector #(-5 -2 -9)) -2)
(probar "B: (mayor-de-vector #(9 1 2))" (mayor-de-vector #(9 1 2)) 9)
