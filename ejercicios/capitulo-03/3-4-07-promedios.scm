; fuentes: UCO-P4-E2, CS2500-S23-Lab5-3, TSPL-3.6.1, 6090-HW5-1, DP-3.2-7, DP-5.2-12
;;; propuesto
; promedio: el promedio de una lista no vacía de números.
; promedio-de-vector: el promedio de un vector no vacío de números.
; promedio-de-notas: el promedio de una lista de notas en la que el
; símbolo x marca una nota que falta; las x no cuentan. Si no queda
; ninguna nota, #f.
; suma y largo, de la sección, ya están escritas.
; (promedio '(72 76 81)) ; ⇒ 229/3
; (promedio-de-notas '(7 x 9 8)) ; ⇒ 8
; (promedio-de-notas '(x x)) ; ⇒ #f

; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; firma: (lista-de a) -> numero
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (promedio l)
  ...)

; firma: (vector-de numero) -> numero
(define (promedio-de-vector v)
  ...)

; firma: (lista-de numero-o-x) -> numero o #f
(define (promedio-de-notas l)
  ...)
;;; solucion
; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; firma: (lista-de a) -> numero
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-no-vacia-de numero) -> numero
(define (promedio l)
  (/ (suma l) (largo l)))

; firma: (vector-de numero) -> numero
(define (promedio-de-vector v)
  (promedio (vector->list v)))

; firma: (lista-de numero-o-x) -> numero
(define (suma-de-notas l)
  (cond ((null? l) 0)
        ((eq? (car l) 'x) (suma-de-notas (cdr l)))
        (else (+ (car l) (suma-de-notas (cdr l))))))

; firma: (lista-de numero-o-x) -> numero
(define (cantidad-de-notas l)
  (cond ((null? l) 0)
        ((eq? (car l) 'x) (cantidad-de-notas (cdr l)))
        (else (+ 1 (cantidad-de-notas (cdr l))))))

; firma: (lista-de numero-o-x) -> numero o #f
(define (promedio-de-notas l)
  (let ((cantidad (cantidad-de-notas l)))
    (if (= cantidad 0)
        #f
        (/ (suma-de-notas l) cantidad))))
;;; pruebas
(probar "las mediciones de 3-2-14" (promedio '(72 76 81)) 229/3)
(probar "un promedio entero" (promedio '(8 6 7)) 7)
(probar "un solo número" (promedio '(5)) 5)
(probar-aprox "con un inexacto" (promedio '(8.5 6 7)) 7.166666666666667 1e-9)
(probar "vector" (promedio-de-vector (vector 4 9 8)) 7)
(probar-aprox "vector con inexactos" (promedio-de-vector (vector 7.5 8 9)) 8.166666666666666 1e-9)
(probar "notas con una x" (promedio-de-notas '(7 x 9 8)) 8)
(probar "notas sin x" (promedio-de-notas '(6 9)) 15/2)
(probar "todas x" (promedio-de-notas '(x x)) #f)
(probar "ninguna nota" (promedio-de-notas '()) #f)
