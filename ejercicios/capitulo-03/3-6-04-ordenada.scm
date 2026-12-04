; fuentes: 61A-H1.4, PY-sp23-hw09.ascending, PY-sp18-hw08.ordered, HtDP2e-ej-145, EF-ordenada, FRBA08-G3-1.22, CA-7.11
;;; propuesto
; ordenada?: si cada número de la lista es menor o igual que el siguiente.
; decreciente?: si cada número de una lista no vacía es estrictamente
; mayor que el siguiente.
; (ordenada? '(1 2 2 5)) ; ⇒ #t
; (decreciente? '(9 4 1)) ; ⇒ #t

; firma: (lista-de numero) -> booleano
(define (ordenada? l)
  ...)

; firma: (lista-no-vacia-de numero) -> booleano
(define (decreciente? l)
  ...)
;;; solucion
; La pregunta mira dos elementos, el primero y el segundo: la vacía y la
; de un elemento no tienen ningún par que falle.
; firma: (lista-de numero) -> booleano
(define (ordenada? l)
  (cond ((null? l) #t)
        ((null? (cdr l)) #t)
        (else (and (<= (car l) (car (cdr l)))
                   (ordenada? (cdr l))))))

; Una lista no vacía: el caso base es la de un elemento.
; firma: (lista-no-vacia-de numero) -> booleano
(define (decreciente? l)
  (if (null? (cdr l))
      #t
      (and (> (car l) (car (cdr l)))
           (decreciente? (cdr l)))))
;;; alternativa con-cond
; Con una cláusula por cada respuesta en lugar de and.
; firma: (lista-de numero) -> booleano
(define (ordenada? l)
  (cond ((or (null? l) (null? (cdr l))) #t)
        ((> (car l) (car (cdr l))) #f)
        (else (ordenada? (cdr l)))))

; firma: (lista-no-vacia-de numero) -> booleano
(define (decreciente? l)
  (cond ((null? (cdr l)) #t)
        ((<= (car l) (car (cdr l))) #f)
        (else (decreciente? (cdr l)))))
;;; pruebas
(probar "ordenada" (ordenada? '(1 2 2 5)) #t)
(probar "desordenada al final" (ordenada? '(1 2 5 4)) #f)
(probar "desordenada al principio" (ordenada? '(3 1 2)) #f)
(probar "la vacía" (ordenada? '()) #t)
(probar "un elemento" (ordenada? '(7)) #t)
(probar "decreciente" (decreciente? '(9 4 1)) #t)
(probar "con un empate" (decreciente? '(9 4 4 1)) #f)
(probar "creciente no es decreciente" (decreciente? '(1 2)) #f)
(probar "un elemento decreciente" (decreciente? '(5)) #t)
;;; contexto
; decreciente?, escrita con and, sobre temperaturas de días seguidos.
(define (decreciente? l)
  (if (null? (cdr l))
      #t
      (and (> (car l) (car (cdr l)))
           (decreciente? (cdr l)))))
;;; predecir
(decreciente? '(30 25))                        ; ⇒ #t
; Un solo par, en orden: la recursión llega a (25), que es decreciente.
(decreciente? '(30 25 28))                     ; ⇒ #f
; El par (25 28) falla: el and da #f aunque el primero esté bien.
(decreciente? '(25 30 28))                     ; ⇒ #f
; El primer par ya falla, y and no sigue mirando.
