; fuentes: CS2500-S23-HW2-3
;;; propuesto
; Un intervalo cerrado [a, b] se representa con el par (a . b), con a <= b.
; Puede ser degenerado, de un solo punto: (4 . 4) es [4, 4].
; Escribir contenido?, que responde si el intervalo i está contenido en el
; intervalo j. Escribir antes los ejemplos con probar, con los bordes y los
; intervalos degenerados.

; firma: (par-de numero numero) (par-de numero numero) -> booleano
; propósito: si todo punto de i está también en j.
(define (contenido? i j)
  ...)
;;; solucion
; firma: (par-de numero numero) (par-de numero numero) -> booleano
; propósito: si todo punto de i está también en j.
(define (contenido? i j)
  (and (<= (car j) (car i))
       (<= (cdr i) (cdr j))))
;;; pruebas
(probar "[2, 5] está en [0, 10]" (contenido? (cons 2 5) (cons 0 10)) #t)
(probar "[0, 10] no está en [2, 5]" (contenido? (cons 0 10) (cons 2 5)) #f)
(probar "un intervalo está en sí mismo" (contenido? (cons 2 5) (cons 2 5)) #t)
(probar "mismo comienzo, termina antes" (contenido? (cons 2 4) (cons 2 5)) #t)
(probar "mismo final, empieza antes" (contenido? (cons 1 5) (cons 2 5)) #f)
(probar "se solapan sin contenerse" (contenido? (cons 3 8) (cons 0 5)) #f)
(probar "disjuntos" (contenido? (cons 6 7) (cons 0 5)) #f)
(probar "un punto adentro" (contenido? (cons 4 4) (cons 0 5)) #t)
(probar "un punto en el borde" (contenido? (cons 5 5) (cons 0 5)) #t)
(probar "un punto afuera" (contenido? (cons 6 6) (cons 0 5)) #f)
(probar "un intervalo no cabe en un punto" (contenido? (cons 2 3) (cons 2 2)) #f)
(probar "un punto en el mismo punto" (contenido? (cons 2 2) (cons 2 2)) #t)
(probar "con negativos y fracciones" (contenido? (cons -1/2 0) (cons -1 1/3)) #t)
