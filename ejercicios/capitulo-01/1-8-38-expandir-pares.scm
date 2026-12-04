; fuentes: UA-P04-E4b
;;; propuesto
; Una lista de pares (elemento . cantidad) se expande en la lista que repite
; cada elemento tantas veces como dice su cantidad.
; (expandir-lista '((a . 2) (b . 1) (c . 3))) ; ⇒ (a a b c c c)
; copias (dada) arma la lista de n copias de un elemento.
(define (copias n x)
  (if (= n 0)
      '()
      (cons x (copias (- n 1) x))))
; A. expandir-lista recibe la lista de pares, con un auxiliar sobre lista.
(define (expandir-lista pares)
  ...)
; B. expandir recibe los pares como argumentos separados, y es recursivo
; directamente, con apply.
; (expandir '(a . 2) '(b . 1)) ; ⇒ (a a b)
(define (expandir . pares)
  ...)
;;; solucion
(define (copias n x)
  (if (= n 0)
      '()
      (cons x (copias (- n 1) x))))
(define (expandir-lista pares)
  (if (null? pares)
      '()
      (append (copias (cdr (car pares)) (car (car pares)))
              (expandir-lista (cdr pares)))))
(define (expandir . pares)
  (if (null? pares)
      '()
      (append (copias (cdr (car pares)) (car (car pares)))
              (apply expandir (cdr pares)))))
;;; pruebas
(probar "A: (expandir-lista '((a . 2) (b . 1) (c . 3)))" (expandir-lista '((a . 2) (b . 1) (c . 3))) '(a a b c c c))
(probar "A: (expandir-lista '())" (expandir-lista '()) '())
(probar "A: (expandir-lista '((x . 0) (y . 1)))" (expandir-lista '((x . 0) (y . 1))) '(y))
(probar "B: (expandir '(a . 2) '(b . 1))" (expandir '(a . 2) '(b . 1)) '(a a b))
(probar "B: (expandir)" (expandir) '())
(probar "B: (expandir '((1 2) . 2))" (expandir '((1 2) . 2)) '((1 2) (1 2)))
