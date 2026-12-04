; fuentes: CA-7.3, UCO13-P4-E14
;;; propuesto
; pares-entre: los números pares de a a b, en orden (a y b, naturales).
; tabla-de-multiplicar: los productos de n por 1, 2, ..., 10.
; cuadrados-hasta: los cuadrados de 1, 2, ..., n.
; (pares-entre 3 10) ; ⇒ (4 6 8 10)
; (tabla-de-multiplicar 7) ; ⇒ (7 14 21 28 35 42 49 56 63 70)
; (cuadrados-hasta 4) ; ⇒ (1 4 9 16)

; firma: natural natural -> (lista-de natural)
(define (pares-entre a b)
  ...)

; firma: numero -> (lista-de numero)
(define (tabla-de-multiplicar n)
  ...)

; firma: natural -> (lista-de natural)
(define (cuadrados-hasta n)
  ...)
;;; solucion
; Como intervalo, con un salto: si a es par, va y se sigue desde a + 2; si
; no, se sigue desde a + 1 sin agregarlo.
; firma: natural natural -> (lista-de natural)
(define (pares-entre a b)
  (cond ((> a b) '())
        ((even? a) (cons a (pares-entre (+ a 2) b)))
        (else (pares-entre (+ a 1) b))))

; multiplos-desde: n por k, n por k + 1, ..., n por 10.
; firma: numero natural -> (lista-de numero)
(define (multiplos-desde n k)
  (if (> k 10)
      '()
      (cons (* n k) (multiplos-desde n (+ k 1)))))

; firma: numero -> (lista-de numero)
(define (tabla-de-multiplicar n)
  (multiplos-desde n 1))

; cuadrados-desde: los cuadrados de k a n.
; firma: natural natural -> (lista-de natural)
(define (cuadrados-desde k n)
  (if (> k n)
      '()
      (cons (* k k) (cuadrados-desde (+ k 1) n))))

; firma: natural -> (lista-de natural)
(define (cuadrados-hasta n)
  (cuadrados-desde 1 n))
;;; alternativa con-intervalo
; Primero el intervalo, y después una transformación de la sección 3.5
; sobre él: generar y transformar como dos pasos.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (lista-de numero) -> (lista-de numero)
(define (dobles l)
  (if (null? l)
      '()
      (cons (* 2 (car l)) (dobles (cdr l)))))

; firma: numero (lista-de numero) -> (lista-de numero)
(define (multiplicados n l)
  (if (null? l)
      '()
      (cons (* n (car l)) (multiplicados n (cdr l)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (cuadrados l)
  (if (null? l)
      '()
      (cons (* (car l) (car l)) (cuadrados (cdr l)))))

; Los pares de a a b son los dobles de los enteros de a/2 (hacia arriba)
; a b/2 (hacia abajo).
; firma: natural natural -> (lista-de natural)
(define (pares-entre a b)
  (dobles (intervalo (quotient (+ a 1) 2) (quotient b 2))))

; firma: numero -> (lista-de numero)
(define (tabla-de-multiplicar n)
  (multiplicados n (intervalo 1 10)))

; firma: natural -> (lista-de natural)
(define (cuadrados-hasta n)
  (cuadrados (intervalo 1 n)))
;;; pruebas
(probar "pares de 3 a 10" (pares-entre 3 10) '(4 6 8 10))
(probar "pares de 4 a 9" (pares-entre 4 9) '(4 6 8))
(probar "desde 0" (pares-entre 0 4) '(0 2 4))
(probar "ninguno" (pares-entre 7 7) '())
(probar "tabla del 7" (tabla-de-multiplicar 7) '(7 14 21 28 35 42 49 56 63 70))
(probar "tabla del 0" (tabla-de-multiplicar 0) '(0 0 0 0 0 0 0 0 0 0))
(probar "cuadrados hasta 4" (cuadrados-hasta 4) '(1 4 9 16))
(probar "cuadrados hasta 0" (cuadrados-hasta 0) '())
(probar "cuadrados hasta 1" (cuadrados-hasta 1) '(1))
