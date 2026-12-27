; fuentes: ML-6-ej5, CA-ej-filter-listas, L6-ej11, FRBA-M5, HtDP2e-mp-16.5-b
; Tres funciones de primer orden con la misma forma, el molde «filtrar»
; de la sección 3.5: solo cambia la pregunta.

; Un cliente es un par (nombre . saldo); debe si su saldo es negativo.
(define clientes
  '((ana . 1200) (bruno . -350) (carla . 0) (dario . -80) (eva . 15)))

; firma: (lista-de cliente) -> (lista-de cliente)
(define (deudores l)
  (cond ((null? l) '())
        ((< (cdr (car l)) 0) (cons (car l) (deudores (cdr l))))
        (else (deudores (cdr l)))))

(deudores clientes)                            ; ⇒ ((bruno . -350) (dario . -80))

; Una palabra es capicúa si se lee igual al derecho y al revés.
; firma: cadena -> booleano
(define (palabra-capicua? s)
  (equal? (string->list s) (reverse (string->list s))))

; firma: (lista-de cadena) -> (lista-de cadena)
(define (capicuas l)
  (cond ((null? l) '())
        ((palabra-capicua? (car l)) (cons (car l) (capicuas (cdr l))))
        (else (capicuas (cdr l)))))

(capicuas '("oso" "sal" "radar" "luz" "reconocer"))
                                               ; ⇒ ("oso" "radar" "reconocer")

; Una factura es un par (numero . monto); es grande si pasa de 10000.
; firma: (lista-de factura) -> (lista-de factura)
(define (facturas-grandes l)
  (cond ((null? l) '())
        ((> (cdr (car l)) 10000) (cons (car l) (facturas-grandes (cdr l))))
        (else (facturas-grandes (cdr l)))))

(facturas-grandes '((101 . 8500) (102 . 23000) (103 . 10000) (104 . 12400)))
                                               ; ⇒ ((102 . 23000) (104 . 12400))

; La receta de abstracción de la sección 5.2: la pregunta pasa a ser un
; parámetro, p. filtrar: los elementos de l que cumplen p, en su orden.
; R5RS no la trae.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; Las tres, como casos particulares.
(filtrar (lambda (c) (< (cdr c) 0)) clientes)  ; ⇒ ((bruno . -350) (dario . -80))
(filtrar palabra-capicua? '("oso" "sal" "radar" "luz" "reconocer"))
                                               ; ⇒ ("oso" "radar" "reconocer")
(filtrar (lambda (f) (> (cdr f) 10000))
         '((101 . 8500) (102 . 23000) (103 . 10000) (104 . 12400)))
                                               ; ⇒ ((102 . 23000) (104 . 12400))

; Con una línea, otra vez la misma función.
; firma: (lista-de cliente) -> (lista-de cliente)
(define (deudores l)
  (filtrar (lambda (c) (< (cdr c) 0)) l))

(deudores clientes)                            ; ⇒ ((bruno . -350) (dario . -80))

; Los positivos de una lista, el primer filtro de MacLennan, y los
; pares de 1 a 6.
(filtrar positive? '(4 -7 1 -2 9 -3))          ; ⇒ (4 1 9)
(filtrar even? '(1 2 3 4 5 6))                 ; ⇒ (2 4 6)
(filtrar even? '())                            ; ⇒ ()

; Una fábrica de predicados de la sección 5.3 da la pregunta.
; firma: numero -> (numero -> booleano)
(define (mayor-que n)
  (lambda (x) (> x n)))

(filtrar (mayor-que 5) '(7 2 9 5 6))           ; ⇒ (7 9 6)

; Puntos como pares (x . y): descartar los que están por encima de una
; altura, con una lambda que ve el límite.
; firma: numero (lista-de punto) -> (lista-de punto)
(define (hasta-la-altura limite puntos)
  (filtrar (lambda (p) (<= (cdr p) limite)) puntos))

(hasta-la-altura 100 '((0 . 40) (10 . 120) (20 . 100) (30 . 250)))
                                               ; ⇒ ((0 . 40) (20 . 100))

; Lo que se sabe de cualquier filtro: el resultado no es más largo que
; la lista, todos sus elementos cumplen p, y filtrar dos veces con la
; misma pregunta da lo mismo que una.
(<= (length (filtrar even? '(1 2 3 4 5 6))) (length '(1 2 3 4 5 6)))
                                               ; ⇒ #t
(filtrar even? (filtrar even? '(1 2 3 4 5 6))) ; ⇒ (2 4 6)

; Con una pregunta que siempre dice que sí, queda la lista entera; con
; una que siempre dice que no, la vacía.
(filtrar (lambda (x) #t) '(a b c))             ; ⇒ (a b c)
(filtrar (lambda (x) #f) '(a b c))             ; ⇒ ()

; La intersección de la sección 3.8, sin recursión: los elementos de a
; que pertenecen a b.
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (interseccion a b)
  (filtrar (lambda (x) (pertenece? x b)) a))

(interseccion '(ana bruno carla eva) '(carla dario ana))
                                               ; ⇒ (ana carla)
