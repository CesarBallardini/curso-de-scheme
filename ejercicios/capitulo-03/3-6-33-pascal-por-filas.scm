; fuentes: FRBA08-G3-1.26, UA-T3-2.6
;;; propuesto
; En el triángulo de Pascal, cada fila empieza y termina con 1, y cada
; número del medio es la suma de los dos que tiene arriba.
; fila-siguiente: la fila que va debajo de la fila dada.
; fila-de-pascal: la fila n; la fila 0 es (1).
; triangulo-de-pascal: las primeras n filas, de la 0 a la n - 1.
; (fila-siguiente '(1 3 3 1)) ; ⇒ (1 4 6 4 1)
; (triangulo-de-pascal 3) ; ⇒ ((1) (1 1) (1 2 1))

; firma: (lista-no-vacia-de natural) -> (lista-no-vacia-de natural)
(define (fila-siguiente fila)
  ...)

; firma: natural -> (lista-no-vacia-de natural)
(define (fila-de-pascal n)
  ...)

; firma: natural -> (lista-de (lista-no-vacia-de natural))
(define (triangulo-de-pascal n)
  ...)
;;; solucion
; sumas-de-vecinos: la suma de cada número con el siguiente, y el último
; solo: (1 3 3 1) da (4 6 4 1).
; firma: (lista-no-vacia-de natural) -> (lista-no-vacia-de natural)
(define (sumas-de-vecinos fila)
  (if (null? (cdr fila))
      fila
      (cons (+ (car fila) (car (cdr fila)))
            (sumas-de-vecinos (cdr fila)))))

; firma: (lista-no-vacia-de natural) -> (lista-no-vacia-de natural)
(define (fila-siguiente fila)
  (cons 1 (sumas-de-vecinos fila)))

; firma: natural -> (lista-no-vacia-de natural)
(define (fila-de-pascal n)
  (if (= n 0)
      (list 1)
      (fila-siguiente (fila-de-pascal (- n 1)))))

; filas-desde: k filas, empezando por la dada.
; firma: (lista-no-vacia-de natural) natural -> (lista-de (lista-no-vacia-de natural))
(define (filas-desde fila k)
  (if (= k 0)
      '()
      (cons fila (filas-desde (fila-siguiente fila) (- k 1)))))

; firma: natural -> (lista-de (lista-no-vacia-de natural))
(define (triangulo-de-pascal n)
  (filas-desde (list 1) n))
;;; alternativa dos-corridas
; La fila siguiente es la suma de la fila con un 0 adelante y la fila con
; un 0 al final: (0 1 3 3 1) más (1 3 3 1 0) da (1 4 6 4 1).
; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (suma-de-tuplas t1 t2)
  (cond ((null? t1) t2)
        ((null? t2) t1)
        (else (cons (+ (car t1) (car t2))
                    (suma-de-tuplas (cdr t1) (cdr t2))))))

; firma: (lista-no-vacia-de natural) -> (lista-no-vacia-de natural)
(define (fila-siguiente fila)
  (suma-de-tuplas (cons 0 fila) (append fila (list 0))))

; firma: natural -> (lista-no-vacia-de natural)
(define (fila-de-pascal n)
  (if (= n 0)
      (list 1)
      (fila-siguiente (fila-de-pascal (- n 1)))))

; firma: (lista-no-vacia-de natural) natural -> (lista-de (lista-no-vacia-de natural))
(define (filas-desde fila k)
  (if (= k 0)
      '()
      (cons fila (filas-desde (fila-siguiente fila) (- k 1)))))

; firma: natural -> (lista-de (lista-no-vacia-de natural))
(define (triangulo-de-pascal n)
  (filas-desde (list 1) n))
;;; pruebas
(probar "debajo de (1 3 3 1)" (fila-siguiente '(1 3 3 1)) '(1 4 6 4 1))
(probar "debajo de (1)" (fila-siguiente '(1)) '(1 1))
(probar "fila 0" (fila-de-pascal 0) '(1))
(probar "fila 5" (fila-de-pascal 5) '(1 5 10 10 5 1))
(probar "suma de la fila 10" (apply + (fila-de-pascal 10)) 1024)
(probar "tres filas" (triangulo-de-pascal 3) '((1) (1 1) (1 2 1)))
(probar "ninguna fila" (triangulo-de-pascal 0) '())
(probar "cinco filas" (length (triangulo-de-pascal 5)) 5)
