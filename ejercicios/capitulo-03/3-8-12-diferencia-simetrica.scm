; fuentes: UCO13-P4-E18
;;; propuesto
; diferencia-simetrica: los elementos que están en uno solo de dos
; conjuntos. El orden del resultado no importa.
; union, interseccion y diferencia ya están escritas.
; (diferencia-simetrica '(1 2 3 4) '(3 4 5)) ; ⇒ un conjunto con 1, 2 y 5

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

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

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia-simetrica a b)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia a b)
  (cond ((null? a) '())
        ((pertenece? (car a) b) (diferencia (cdr a) b))
        (else (cons (car a) (diferencia (cdr a) b)))))

; Los que están solo en a, junto con los que están solo en b.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia-simetrica a b)
  (union (diferencia a b) (diferencia b a)))
;;; alternativa sin-los-comunes
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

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

; Todos, menos los que están en los dos.
; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (diferencia-simetrica a b)
  (diferencia (union a b) (interseccion a b)))
;;; pruebas
(probar "dos en común" (sort (diferencia-simetrica '(1 2 3 4) '(3 4 5)) <) '(1 2 5))
(probar "sin comunes" (sort (diferencia-simetrica '(1 2) '(3)) <) '(1 2 3))
(probar "iguales" (diferencia-simetrica '(1 2 3) '(3 1 2)) '())
(probar "con el vacío" (sort (diferencia-simetrica '() '(7 5)) <) '(5 7))
(probar "es conmutativa"
        (sort (diferencia-simetrica '(9 4 6) '(6 1)) <)
        (sort (diferencia-simetrica '(6 1) '(9 4 6)) <))
(probar "incluido" (sort (diferencia-simetrica '(2) '(1 2 3)) <) '(1 3))
