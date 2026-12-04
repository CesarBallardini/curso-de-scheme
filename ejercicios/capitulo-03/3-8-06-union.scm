; fuentes: C311-a2-2, CS2500-S23-HW9-8, ML-4.26
;;; propuesto
; Dos uniones más de dos conjuntos sin repetidos, distintas de la del
; texto. El orden de los elementos del resultado no importa.
; union-sin-recursion: sin recursión propia, con sin-repetidos (3-8-01)
; y append.
; union-por-agregado: con la recursión sobre b, agregando a a cada
; elemento de b.
; pertenece?, agregado y sin-repetidos ya están escritas.
; (union-sin-recursion '(1 2 5) '(2 3)) ; ⇒ un conjunto con 1, 2, 3 y 5

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union-sin-recursion a b)
  ...)

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union-por-agregado a b)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (conjunto-de a) -> (conjunto-de a)
(define (agregado x s)
  (if (pertenece? x s)
      s
      (cons x s)))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; Los elementos de los dos, juntos, cada uno una vez.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union-sin-recursion a b)
  (sin-repetidos (append a b)))

; Invariante: el resultado es la unión de a con los elementos de b.
; Cada paso pasa un elemento de b a a; con b vacío, la unión es a.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union-por-agregado a b)
  (if (null? b)
      a
      (union-por-agregado (agregado (car b) a) (cdr b))))
;;; pruebas
(probar "sin recursión: uno en común" (sort (union-sin-recursion '(1 2 5) '(2 3)) <) '(1 2 3 5))
(probar "sin recursión: sin comunes" (length (union-sin-recursion '(1 2) '(3 4 5))) 5)
(probar "sin recursión: con la vacía" (sort (union-sin-recursion '() '(4 2)) <) '(2 4))
(probar "sin recursión: iguales" (sort (union-sin-recursion '(3 1) '(1 3)) <) '(1 3))
(probar "por agregado: uno en común" (sort (union-por-agregado '(1 2 5) '(2 3)) <) '(1 2 3 5))
(probar "por agregado: con la vacía" (sort (union-por-agregado '(4 2) '()) <) '(2 4))
(probar "por agregado: a la vacía" (sort (union-por-agregado '() '(4 2)) <) '(2 4))
(probar "por agregado: sin comunes" (length (union-por-agregado '(1 2) '(3 4 5))) 5)
