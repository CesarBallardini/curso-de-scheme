; fuentes: L99-P18, ML-3.63, CHI-EJ-2.6
;;; propuesto
; tramo: los elementos de l de la posición i a la k, las dos incluidas,
; contando desde 1. Si i es mayor que k, la vacía; si k pasa el largo, hasta
; el final. Precondición: i >= 1.
; Primero con primeros y sin-los-primeros, que ya están escritas; después,
; si se quiere, en una sola recursión.
; (tramo '(a b c d e f g) 3 5) ; ⇒ (c d e)
; (tramo '(a b c) 2 9) ; ⇒ (b c)

; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) numero numero -> (lista-de a)
(define (tramo l i k)
  ...)
;;; solucion
; firma: numero (lista-de a) -> (lista-de a)
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

; firma: numero (lista-de a) -> (lista-de a)
(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

; firma: (lista-de a) numero numero -> (lista-de a)
(define (tramo l i k)
  (if (> i k)
      '()
      (primeros (+ (- k i) 1) (sin-los-primeros (- i 1) l))))
;;; alternativa una-recursion
; Mientras i es mayor que 1, se saltea el primero; cuando llega a 1, se
; toman elementos hasta que k llega a 0. Los dos números bajan juntos.
; firma: (lista-de a) numero numero -> (lista-de a)
(define (tramo l i k)
  (cond ((or (null? l) (> i k)) '())
        ((> i 1) (tramo (cdr l) (- i 1) (- k 1)))
        (else (cons (car l) (tramo (cdr l) 1 (- k 1))))))
;;; pruebas
(define notas '(a b c d e f g))
(probar "en el medio" (tramo notas 3 5) '(c d e))
(probar "desde el principio" (tramo notas 1 2) '(a b))
(probar "hasta el final" (tramo notas 6 7) '(f g))
(probar "un solo elemento" (tramo notas 4 4) '(d))
(probar "la lista entera" (tramo notas 1 7) notas)
(probar "i mayor que k" (tramo notas 5 3) '())
(probar "k pasa el largo" (tramo '(a b c) 2 9) '(b c))
(probar "i pasa el largo" (tramo '(a b c) 5 7) '())
(probar "de la vacía" (tramo '() 1 3) '())
