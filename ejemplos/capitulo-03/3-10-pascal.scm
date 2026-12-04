; fuentes: 61A-N3, L4-ej11, L4-ej12, L4-ej13, TFP-regla-3
; Un elemento del triángulo de Pascal por la regla del triángulo: la
; suma de los dos de arriba. Es otra recursión en árbol, y repite los
; mismos subproblemas muchas veces; la versión por filas no.

; elemento-de-pascal: el número de la fila n, columna k, contando las
; dos desde 0. Los bordes valen 1.
; firma: natural natural -> natural
(define (elemento-de-pascal n k)
  (if (or (= k 0) (= k n))
      1
      (+ (elemento-de-pascal (- n 1) (- k 1))
         (elemento-de-pascal (- n 1) k))))

(elemento-de-pascal 4 2)                       ; ⇒ 6
(elemento-de-pascal 6 2)                       ; ⇒ 15
(map (lambda (k) (elemento-de-pascal 5 k)) '(0 1 2 3 4 5)) ; ⇒ (1 5 10 10 5 1)

; fila-de-pascal, del ejercicio 3-6-33: cada fila sale de la anterior.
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

; Los elementos de la fila 6, uno por uno, son la fila 6.
(fila-de-pascal 6)                             ; ⇒ (1 6 15 20 15 6 1)
(equal? (map (lambda (k) (elemento-de-pascal 6 k)) '(0 1 2 3 4 5 6))
        (fila-de-pascal 6))                    ; ⇒ #t

; El mismo número es el coeficiente binomial: n! / (k! (n - k)!).
; firma: natural -> natural
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

; firma: natural natural -> natural
(define (binomial n k)
  (/ (factorial n) (* (factorial k) (factorial (- n k)))))

(binomial 6 2)                                 ; ⇒ 15
(= (elemento-de-pascal 10 4) (binomial 10 4))  ; ⇒ #t
(binomial 10 4)                                ; ⇒ 210

; sumas-de-elemento-de-pascal: cuántas sumas hace elemento-de-pascal. Un
; borde no suma; los demás hacen una suma y las de sus dos subproblemas.
; firma: natural natural -> natural
(define (sumas-de-elemento-de-pascal n k)
  (if (or (= k 0) (= k n))
      0
      (+ 1
         (sumas-de-elemento-de-pascal (- n 1) (- k 1))
         (sumas-de-elemento-de-pascal (- n 1) k))))

; Cada hoja del árbol es un 1 del borde, y el elemento es la suma de
; todas esas hojas: con C(n, k) hojas, hace C(n, k) - 1 sumas.
(sumas-de-elemento-de-pascal 4 2)              ; ⇒ 5
(sumas-de-elemento-de-pascal 10 4)             ; ⇒ 209
(sumas-de-elemento-de-pascal 16 8)             ; ⇒ 12869

; sumas-de-fila-de-pascal: cuántas sumas hace fila-de-pascal. La fila
; n - 1 tiene n elementos, y sumas-de-vecinos hace n - 1 sumas con ellos.
; firma: natural -> natural
(define (sumas-de-fila-de-pascal n)
  (if (= n 0)
      0
      (+ (sumas-de-fila-de-pascal (- n 1)) (- n 1))))

(sumas-de-fila-de-pascal 4)                    ; ⇒ 6
(sumas-de-fila-de-pascal 16)                   ; ⇒ 120
