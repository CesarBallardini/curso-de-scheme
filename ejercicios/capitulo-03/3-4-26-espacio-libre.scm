; fuentes: ST98-Q1-4
;;; propuesto
; Un contenedor es una lista (capacidad ocupado), en metros cúbicos, con
; ocupado entre 0 y la capacidad.
; espacio-libre: cuánto espacio queda en total en una lista de contenedores.
; cantidad-de-llenos: cuántos contenedores no tienen espacio libre.
; (espacio-libre deposito) ; ⇒ 22
; (cantidad-de-llenos deposito) ; ⇒ 2

(define deposito
  '((30 30) (20 12) (40 26) (10 10)))

; firma: (lista-de contenedor) -> numero
(define (espacio-libre contenedores)
  ...)

; firma: (lista-de contenedor) -> numero
(define (cantidad-de-llenos contenedores)
  ...)
;;; solucion
(define deposito
  '((30 30) (20 12) (40 26) (10 10)))

; libre: el espacio libre de un contenedor.
; firma: contenedor -> numero
(define (libre c)
  (- (car c) (car (cdr c))))

; firma: (lista-de contenedor) -> numero
(define (espacio-libre contenedores)
  (if (null? contenedores)
      0
      (+ (libre (car contenedores)) (espacio-libre (cdr contenedores)))))

; firma: (lista-de contenedor) -> numero
(define (cantidad-de-llenos contenedores)
  (cond ((null? contenedores) 0)
        ((= (libre (car contenedores)) 0)
         (+ 1 (cantidad-de-llenos (cdr contenedores))))
        (else (cantidad-de-llenos (cdr contenedores)))))
;;; pruebas
(probar "espacio libre" (espacio-libre deposito) 22)
(probar "todo lleno" (espacio-libre '((5 5) (8 8))) 0)
(probar "sin contenedores" (espacio-libre '()) 0)
(probar "llenos" (cantidad-de-llenos deposito) 2)
(probar "ninguno lleno" (cantidad-de-llenos '((5 0) (8 7))) 0)
(probar "sin contenedores, ninguno lleno" (cantidad-de-llenos '()) 0)
(probar "con medio metro" (espacio-libre '((5 9/2) (3 3))) 1/2)
