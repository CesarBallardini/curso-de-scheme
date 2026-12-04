; fuentes: CS017-F18-HW2-3
;;; propuesto
; 1. suma-de-angulos recibe la cantidad de lados de un polígono convexo
;    (3 o más) y devuelve la suma de sus ángulos interiores, en grados.
(define (suma-de-angulos lados)
  ...)
; 2. suma-hasta recibe un entero n ≥ 0 y devuelve 0 + 1 + 2 + ... + n,
;    como entero exacto, con una fórmula y sin recursión.
(define (suma-hasta n)
  ...)
;;; solucion
(define (suma-de-angulos lados)
  (* 180 (- lados 2)))
(define (suma-hasta n)
  (/ (* n (+ n 1)) 2))
;;; pruebas
(probar "triángulo" (suma-de-angulos 3) 180)
(probar "cuadrilátero" (suma-de-angulos 4) 360)
(probar "hexágono" (suma-de-angulos 6) 720)
(probar "suma hasta 0" (suma-hasta 0) 0)
(probar "suma hasta 4" (suma-hasta 4) 10)
(probar "suma hasta 100" (suma-hasta 100) 5050)
(probar "suma hasta 7" (suma-hasta 7) 28)
