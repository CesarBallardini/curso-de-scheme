; fuentes: ML-4.27, ML-4.8
;;; propuesto
; puede-cursar?: si todas las correlativas de una materia (números de
; materia) están entre las aprobadas.
; subconjunto-ordenado?: si el conjunto ordenado a está incluido en el
; conjunto ordenado b, escrito desde las reglas del enunciado.
; subconjunto? (de la sección) ya está escrita.
; (puede-cursar? '(1 4) '(4 2 1 7)) ; ⇒ #t
; (subconjunto-ordenado? '(2 7) '(1 2 5 7)) ; ⇒ #t

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (cond ((null? a) #t)
        ((pertenece? (car a) b) (subconjunto? (cdr a) b))
        (else #f)))

; firma: (conjunto-de natural) (conjunto-de natural) -> booleano
(define (puede-cursar? correlativas aprobadas)
  ...)

; firma: (conjunto-ordenado-de numero) (conjunto-ordenado-de numero) -> booleano
(define (subconjunto-ordenado? a b)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (cond ((null? a) #t)
        ((pertenece? (car a) b) (subconjunto? (cdr a) b))
        (else #f)))

; firma: (conjunto-de natural) (conjunto-de natural) -> booleano
(define (puede-cursar? correlativas aprobadas)
  (subconjunto? correlativas aprobadas))

; Una cláusula por regla. Los dos primeros se comparan, como en mezcla.
; firma: (conjunto-ordenado-de numero) (conjunto-ordenado-de numero) -> booleano
(define (subconjunto-ordenado? a b)
  (cond ((null? a) #t)
        ((null? b) #f)
        ((= (car a) (car b)) (subconjunto-ordenado? (cdr a) (cdr b)))
        ((< (car a) (car b)) #f)
        (else (subconjunto-ordenado? a (cdr b)))))
;;; pruebas
(probar "correlativas aprobadas" (puede-cursar? '(1 4) '(4 2 1 7)) #t)
(probar "falta una" (puede-cursar? '(1 3) '(4 2 1 7)) #f)
(probar "sin correlativas" (puede-cursar? '() '()) #t)
(probar "ordenado: incluido" (subconjunto-ordenado? '(2 7) '(1 2 5 7)) #t)
(probar "ordenado: falta uno en el medio" (subconjunto-ordenado? '(2 6) '(1 2 5 7)) #f)
(probar "ordenado: falta uno al final" (subconjunto-ordenado? '(2 9) '(1 2 5 7)) #f)
(probar "ordenado: el vacío" (subconjunto-ordenado? '() '(3)) #t)
(probar "ordenado: en el vacío" (subconjunto-ordenado? '(3) '()) #f)
(probar "ordenado: iguales" (subconjunto-ordenado? '(1 5) '(1 5)) #t)
(probar "ordenado: el primero menor" (subconjunto-ordenado? '(0 2) '(1 2 5 7)) #f)
;;; contexto
; La inclusión de (2 4) en (4 3 2), paso a paso.
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

(define (subconjunto? a b)
  (cond ((null? a) #t)
        ((pertenece? (car a) b) (subconjunto? (cdr a) b))
        (else #f)))
;;; predecir
(pertenece? 2 '(4 3 2))                        ; ⇒ #t
; La primera pregunta de (subconjunto? '(2 4) '(4 3 2)): el 2 pertenece, así que la respuesta es la de (subconjunto? '(4) '(4 3 2)).
(pertenece? 4 '(4 3 2))                        ; ⇒ #t
; El 4 también: la respuesta es la de (subconjunto? '() '(4 3 2)).
(subconjunto? '() '(4 3 2))                    ; ⇒ #t
; El vacío está incluido en cualquier conjunto.
(subconjunto? '(2 4) '(4 3 2))                 ; ⇒ #t
; Las tres llamadas valen lo mismo. El orden de los elementos de cada lista no importa.
(subconjunto? '(4 3 2) '(2 4))                 ; ⇒ #f
; Al revés no: el 4 pertenece, pero el 3 no, y la tercera cláusula responde #f.
