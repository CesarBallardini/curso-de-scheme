; fuentes: CS017-F17-HW1-3, CS017-F17-HW5-5, CS017-F17-HW4-6, ML-2.20, ML-2.28
;;; propuesto
; permutacion?: si las listas a y b tienen los mismos elementos, cada
; uno repetido la misma cantidad de veces, en cualquier orden. Sirve
; para comparar dos planillas de asistencia, en las que un alumno puede
; figurar más de una vez.
; pertenece? (3.2) y sin-primero (3.2) ya están escritas.
; (permutacion? '("Ana" "Luis" "Ana") '("Luis" "Ana" "Ana")) ; ⇒ #t
; (permutacion? '("Ana" "Luis" "Ana") '("Luis" "Ana")) ; ⇒ #f

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; firma: (lista-de a) (lista-de a) -> booleano
(define (permutacion? a b)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

; Cada elemento de a tiene que tachar una aparición en b. Al final no
; tiene que sobrar nada en b.
; firma: (lista-de a) (lista-de a) -> booleano
(define (permutacion? a b)
  (cond ((null? a) (null? b))
        ((pertenece? (car a) b) (permutacion? (cdr a) (sin-primero (car a) b)))
        (else #f)))
;;; alternativa ordenando
; Para listas de números: ordenadas, las dos tienen que ser iguales.
; firma: (lista-de numero) (lista-de numero) -> booleano
(define (permutacion? a b)
  (equal? (sort a <) (sort b <)))
;;; pruebas
(probar "otro orden" (permutacion? '(3 1 2 1) '(1 1 3 2)) #t)
(probar "falta una repetición" (permutacion? '(3 1 2 1) '(1 3 2)) #f)
(probar "sobra uno" (permutacion? '(1 2) '(2 1 2)) #f)
(probar "las dos vacías" (permutacion? '() '()) #t)
(probar "una vacía" (permutacion? '() '(5)) #f)
(probar "iguales" (permutacion? '(4 5 6) '(4 5 6)) #t)
(probar "distintos elementos" (permutacion? '(1 2 3) '(1 2 4)) #f)
;;; contexto
; La igualdad de conjuntos de la sección, y equal?, sobre conjuntos
; escritos por extensión, algunos con repetidos.
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

(define (subconjunto? a b)
  (cond ((null? a) #t)
        ((pertenece? (car a) b) (subconjunto? (cdr a) b))
        (else #f)))

(define (conjuntos-iguales? a b)
  (and (subconjunto? a b) (subconjunto? b a)))
;;; predecir
(conjuntos-iguales? '(1 2 3) '(3 1 2))         ; ⇒ #t
; Los mismos elementos en otro orden: el mismo conjunto.
(equal? '(1 2 3) '(3 1 2))                     ; ⇒ #f
; Como listas son distintas: en una lista, el orden importa.
(conjuntos-iguales? '(1 1 2) '(2 1))           ; ⇒ #t
; Leídas como conjuntos con repetidos, las dos representan {1, 2}: cada elemento de una está en la otra.
(equal? '(1 1 2) '(1 2))                       ; ⇒ #f
; Como listas son distintas: en una lista, las repeticiones importan.
(conjuntos-iguales? '(1 2) '(1 2 3))           ; ⇒ #f
; (1 2) está incluido en (1 2 3), pero no al revés: el 3 falta.
(conjuntos-iguales? '() '())                   ; ⇒ #t
; El vacío está incluido en el vacío, en los dos sentidos.
(conjuntos-iguales? '((1 2)) '((2 1)))         ; ⇒ #f
; Los elementos son listas, y se comparan con equal?: (1 2) y (2 1) son elementos distintos.
(conjuntos-iguales? '(a b a) '(b b a))         ; ⇒ #t
; Como conjuntos, los dos son {a, b}.
(conjuntos-iguales? '(a b) '(a b c))           ; ⇒ #f
; El c sobra en el segundo.
