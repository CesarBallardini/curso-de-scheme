; fuentes: ML-3.51, ML-3.52, ML-3.53, ML-3.55, ML-3.56, FT98-PS2-C6, FT98-PS2-C8
;;; propuesto
; Un vector numérico se representa como una lista de números.
; productos-de-pares: de una lista de listas (a b), la lista de los productos.
; producto-elemento-a-elemento: con cremallera y productos-de-pares.
; producto-interno: la suma de los productos elemento a elemento.
; diferencias: v menos w, elemento a elemento (los dos del mismo largo).
; suma-de-cuadrados-de-diferencias: la suma de los cuadrados de las
; diferencias entre v y w.
; par-valido?: si un dato es una lista (oferta pedido) de dos enteros
; exactos no negativos.
; (producto-elemento-a-elemento '(1 2 3) '(4 5 6)) ; ⇒ (4 10 18)
; (producto-interno '(1 2 3) '(4 5 6)) ; ⇒ 32
; (diferencias '(10 8) '(7 9)) ; ⇒ (3 -1)

; cremallera y suma, ya escritas.
; firma: (lista-de a) (lista-de b) -> (lista-de (lista a b))
(define (cremallera l1 l2)
  (if (or (null? l1) (null? l2))
      '()
      (cons (list (car l1) (car l2))
            (cremallera (cdr l1) (cdr l2)))))

; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; firma: (lista-de (lista numero numero)) -> (lista-de numero)
(define (productos-de-pares l)
  ...)

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (producto-elemento-a-elemento v w)
  ...)

; firma: (lista-de numero) (lista-de numero) -> numero
(define (producto-interno v w)
  ...)

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (diferencias v w)
  ...)

; firma: (lista-de numero) (lista-de numero) -> numero
(define (suma-de-cuadrados-de-diferencias v w)
  ...)

; firma: a -> booleano
(define (par-valido? x)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de b) -> (lista-de (lista a b))
(define (cremallera l1 l2)
  (if (or (null? l1) (null? l2))
      '()
      (cons (list (car l1) (car l2))
            (cremallera (cdr l1) (cdr l2)))))

; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; firma: (lista-de (lista numero numero)) -> (lista-de numero)
(define (productos-de-pares l)
  (if (null? l)
      '()
      (cons (* (car (car l)) (car (cdr (car l))))
            (productos-de-pares (cdr l)))))

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (producto-elemento-a-elemento v w)
  (productos-de-pares (cremallera v w)))

; firma: (lista-de numero) (lista-de numero) -> numero
(define (producto-interno v w)
  (suma (producto-elemento-a-elemento v w)))

; firma: (lista-de numero) (lista-de numero) -> (lista-de numero)
(define (diferencias v w)
  (if (null? v)
      '()
      (cons (- (car v) (car w))
            (diferencias (cdr v) (cdr w)))))

; firma: (lista-de numero) -> (lista-de numero)
(define (cuadrados l)
  (if (null? l)
      '()
      (cons (* (car l) (car l)) (cuadrados (cdr l)))))

; firma: (lista-de numero) (lista-de numero) -> numero
(define (suma-de-cuadrados-de-diferencias v w)
  (suma (cuadrados (diferencias v w))))

; firma: a -> booleano
(define (natural? x)
  (and (integer? x) (exact? x) (>= x 0)))

; firma: a -> booleano
(define (par-valido? x)
  (and (pair? x)
       (pair? (cdr x))
       (null? (cdr (cdr x)))
       (natural? (car x))
       (natural? (car (cdr x)))))
;;; pruebas
(probar "productos de pares" (productos-de-pares '((2 3) (4 5))) '(6 20))
(probar "elemento a elemento" (producto-elemento-a-elemento '(1 2 3) '(4 5 6)) '(4 10 18))
(probar "elemento a elemento, vacíos" (producto-elemento-a-elemento '() '()) '())
(probar "interno" (producto-interno '(1 2 3) '(4 5 6)) 32)
(probar "ortogonales" (producto-interno '(1 0) '(0 7)) 0)
(probar "diferencias" (diferencias '(10 8) '(7 9)) '(3 -1))
(probar "ofertas y pedidos" (diferencias '(120 80 95) '(100 80 110)) '(20 0 -15))
(probar "mínimos cuadrados" (suma-de-cuadrados-de-diferencias '(1 2 3) '(1 4 0)) 13)
(probar "mismos vectores" (suma-de-cuadrados-de-diferencias '(5 5) '(5 5)) 0)
(probar "par válido" (par-valido? '(120 100)) #t)
(probar "negativo" (par-valido? '(120 -1)) #f)
(probar "inexacto" (par-valido? '(1.5 2)) #f)
(probar "tres elementos" (par-valido? '(1 2 3)) #f)
(probar "no es lista" (par-valido? 7) #f)
