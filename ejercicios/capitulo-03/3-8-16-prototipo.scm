; fuentes: ML-4.29
;;; propuesto
; El prototipo completo de los conjuntos como listas sin repetidos, sin
; mirar las páginas anteriores: las ocho operaciones en un solo bloque.
; pertenece?, agregado, cardinal, union, interseccion, diferencia y
; subconjunto? hacen lo mismo que en la sección y en los ejercicios
; 3-8-04 y 3-8-05.

(define conjunto-vacio '())

; firma: a (conjunto-de a) -> booleano
(define (pertenece? x s)
  ...)

; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  ...)

; firma: (conjunto-de a) -> natural
(define (cardinal s)
  ...)

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  ...)

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  ...)

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  ...)

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  ...)
;;; solucion
(define conjunto-vacio '())

; firma: a (conjunto-de a) -> booleano
(define (pertenece? x s)
  (cond ((null? s) #f)
        ((equal? (car s) x) #t)
        (else (pertenece? x (cdr s)))))

; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))

; Sin repetidos, el cardinal es el largo.
; firma: (conjunto-de a) -> natural
(define (cardinal s)
  (length s))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (if (null? a)
      b
      (agregado (car a) (union (cdr a) b))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (cons (car a) (interseccion (cdr a) b)))
        (else (interseccion (cdr a) b))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (diferencia (cdr a) b))
        (else (cons (car a) (diferencia (cdr a) b)))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (or (null? a)
      (and (pertenece? (car a) b)
           (subconjunto? (cdr a) b))))
;;; pruebas
(probar "nada pertenece al vacío" (pertenece? 1 conjunto-vacio) #f)
(probar "lo agregado pertenece" (pertenece? 4 (agregado 4 '(1 2))) #t)
(probar "agregar dos veces" (agregado 2 (agregado 2 conjunto-vacio)) '(2))
(probar "cardinal" (cardinal (agregado 1 (agregado 2 (agregado 1 conjunto-vacio)))) 2)
(probar "cardinal del vacío" (cardinal conjunto-vacio) 0)
(probar "unión" (sort (union '(1 2 5) '(2 3)) <) '(1 2 3 5))
(probar "unión con el vacío" (sort (union '(3 1) '()) <) '(1 3))
(probar "intersección" (sort (interseccion '(1 2 5) '(5 2 3)) <) '(2 5))
(probar "intersección vacía" (interseccion '(1 2) '(3)) '())
(probar "diferencia" (sort (diferencia '(1 2 5) '(2 3)) <) '(1 5))
(probar "diferencia con el vacío" (sort (diferencia '(4 1) '()) <) '(1 4))
(probar "subconjunto" (subconjunto? '(5 1) '(1 3 5)) #t)
(probar "no subconjunto" (subconjunto? '(5 2) '(1 3 5)) #f)
(probar "el vacío es subconjunto" (subconjunto? '() '(1)) #t)
