; fuentes: PDR-RES-012, ML-3.21, C311-a1-6, WFM-ej-zip2, RFSE-ej-pair
;;; propuesto
; cremallera: la lista de las listas (x y), con x de l1 e y de l2 en la
; misma posición. Si una lista es más larga, lo que le sobra se descarta.
; (cremallera '(1 2 3) '(a b c)) ; ⇒ ((1 a) (2 b) (3 c))
; (cremallera '(1 2 3) '(a)) ; ⇒ ((1 a))

; firma: (lista-de a) (lista-de b) -> (lista-de (lista a b))
(define (cremallera l1 l2)
  ...)
;;; solucion
; firma: (lista-de a) (lista-de b) -> (lista-de (lista a b))
(define (cremallera l1 l2)
  (if (or (null? l1) (null? l2))
      '()
      (cons (list (car l1) (car l2))
            (cremallera (cdr l1) (cdr l2)))))
;;; alternativa con-cond
; firma: (lista-de a) (lista-de b) -> (lista-de (lista a b))
(define (cremallera l1 l2)
  (cond ((null? l1) '())
        ((null? l2) '())
        (else (cons (list (car l1) (car l2))
                    (cremallera (cdr l1) (cdr l2))))))
;;; pruebas
(probar "mismo largo" (cremallera '(1 2 3) '(a b c)) '((1 a) (2 b) (3 c)))
(probar "la primera más larga" (cremallera '(1 2 3) '(a)) '((1 a)))
(probar "la segunda más larga" (cremallera '(1) '(a b c)) '((1 a)))
(probar "una vacía" (cremallera '() '(a b)) '())
(probar "las dos vacías" (cremallera '() '()) '())
(probar "con listas" (cremallera '((1) (2)) '("x" "y")) '(((1) "x") ((2) "y")))
