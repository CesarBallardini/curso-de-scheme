; fuentes: HtDP2e-ej-262
;;; propuesto
; fila-unitaria: una fila de n números, todos 0 salvo un 1 en la posición
; k (contando desde 1).
; matriz-identidad: la matriz identidad de n por n, como lista de filas.
; (fila-unitaria 4 2) ; ⇒ (0 1 0 0)
; (matriz-identidad 3) ; ⇒ ((1 0 0) (0 1 0) (0 0 1))

; firma: natural natural -> (lista-de natural)
(define (fila-unitaria n k)
  ...)

; firma: natural -> (lista-de (lista-de natural))
(define (matriz-identidad n)
  ...)
;;; solucion
; fila-desde: las posiciones de i a n de la fila con el 1 en k.
; firma: natural natural natural -> (lista-de natural)
(define (fila-desde i n k)
  (if (> i n)
      '()
      (cons (if (= i k) 1 0) (fila-desde (+ i 1) n k))))

; firma: natural natural -> (lista-de natural)
(define (fila-unitaria n k)
  (fila-desde 1 n k))

; filas-desde: las filas k a n de la identidad.
; firma: natural natural -> (lista-de (lista-de natural))
(define (filas-desde k n)
  (if (> k n)
      '()
      (cons (fila-unitaria n k) (filas-desde (+ k 1) n))))

; firma: natural -> (lista-de (lista-de natural))
(define (matriz-identidad n)
  (filas-desde 1 n))
;;; alternativa con-define-interno
; Los auxiliares, como define internos: ven n sin recibirlo.
; firma: natural natural -> (lista-de natural)
(define (fila-unitaria n k)
  (define (fila-desde i)
    (if (> i n)
        '()
        (cons (if (= i k) 1 0) (fila-desde (+ i 1)))))
  (fila-desde 1))

; firma: natural -> (lista-de (lista-de natural))
(define (matriz-identidad n)
  (define (filas-desde k)
    (if (> k n)
        '()
        (cons (fila-unitaria n k) (filas-desde (+ k 1)))))
  (filas-desde 1))
;;; pruebas
(probar "fila" (fila-unitaria 4 2) '(0 1 0 0))
(probar "fila con el 1 al final" (fila-unitaria 3 3) '(0 0 1))
(probar "fila de uno" (fila-unitaria 1 1) '(1))
(probar "tres" (matriz-identidad 3) '((1 0 0) (0 1 0) (0 0 1)))
(probar "uno" (matriz-identidad 1) '((1)))
(probar "cero" (matriz-identidad 0) '())
(probar "filas de la de cinco" (length (matriz-identidad 5)) 5)
