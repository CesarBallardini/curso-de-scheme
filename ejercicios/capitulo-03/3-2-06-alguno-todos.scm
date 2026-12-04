; fuentes: CA-7.8, PY-fa19-disc11.has-even, HtDP2e-ej-142
;;; propuesto
; alguno-par?: si algún elemento de una lista de enteros es par.
; todos-positivos?: si todos los elementos de una lista de números son
; mayores que 0.
; primer-par: el primer elemento par de una lista de enteros, o #f.
; primero-que-no-entra: el primer rectángulo de la lista que no entra en un
; marco de ancho a y alto h, o #f. Un rectángulo es la lista (ancho alto), y
; entra si su ancho es a lo sumo a y su alto, a lo sumo h.
; (alguno-par? '(3 8 5)) ; ⇒ #t
; (todos-positivos? '(3 8 5)) ; ⇒ #t
; (primer-par '(3 8 5 2)) ; ⇒ 8
; (primero-que-no-entra 10 5 '((4 3) (12 2) (9 9))) ; ⇒ (12 2)

; firma: (lista-de numero) -> booleano
(define (alguno-par? l)
  ...)

; firma: (lista-de numero) -> booleano
(define (todos-positivos? l)
  ...)

; firma: (lista-de numero) -> numero o #f
(define (primer-par l)
  ...)

; firma: numero numero (lista-de rectangulo) -> rectangulo o #f
(define (primero-que-no-entra a h l)
  ...)
;;; solucion
; firma: (lista-de numero) -> booleano
(define (alguno-par? l)
  (cond ((null? l) #f)
        ((even? (car l)) #t)
        (else (alguno-par? (cdr l)))))

; firma: (lista-de numero) -> booleano
(define (todos-positivos? l)
  (cond ((null? l) #t)
        ((> (car l) 0) (todos-positivos? (cdr l)))
        (else #f)))

; firma: (lista-de numero) -> numero o #f
(define (primer-par l)
  (cond ((null? l) #f)
        ((even? (car l)) (car l))
        (else (primer-par (cdr l)))))

; firma: numero numero rectangulo -> booleano
(define (entra? a h r)
  (and (<= (car r) a)
       (<= (car (cdr r)) h)))

; firma: numero numero (lista-de rectangulo) -> rectangulo o #f
(define (primero-que-no-entra a h l)
  (cond ((null? l) #f)
        ((entra? a h (car l)) (primero-que-no-entra a h (cdr l)))
        (else (car l))))
;;; alternativa con-or-y-and
; firma: (lista-de numero) -> booleano
(define (alguno-par? l)
  (and (not (null? l))
       (or (even? (car l))
           (alguno-par? (cdr l)))))

; firma: (lista-de numero) -> booleano
(define (todos-positivos? l)
  (or (null? l)
      (and (> (car l) 0)
           (todos-positivos? (cdr l)))))

; firma: (lista-de numero) -> numero o #f
(define (primer-par l)
  (cond ((null? l) #f)
        ((even? (car l)) (car l))
        (else (primer-par (cdr l)))))

; firma: numero numero rectangulo -> booleano
(define (entra? a h r)
  (and (<= (car r) a)
       (<= (car (cdr r)) h)))

; firma: numero numero (lista-de rectangulo) -> rectangulo o #f
(define (primero-que-no-entra a h l)
  (cond ((null? l) #f)
        ((entra? a h (car l)) (primero-que-no-entra a h (cdr l)))
        (else (car l))))
;;; pruebas
(probar "alguno-par?: uno en el medio" (alguno-par? '(3 8 5)) #t)
(probar "alguno-par?: ninguno" (alguno-par? '(3 7 5)) #f)
(probar "alguno-par?: la vacía" (alguno-par? '()) #f)
(probar "alguno-par?: el cero es par" (alguno-par? '(1 0)) #t)
(probar "todos-positivos?: sí" (todos-positivos? '(3 8 5)) #t)
(probar "todos-positivos?: un cero" (todos-positivos? '(3 0 5)) #f)
(probar "todos-positivos?: la vacía" (todos-positivos? '()) #t)
(probar "todos-positivos?: el último negativo" (todos-positivos? '(1 2 -3)) #f)
(probar "primer-par: el primero de dos" (primer-par '(3 8 5 2)) 8)
(probar "primer-par: ninguno" (primer-par '(3 5)) #f)
(probar "primer-par: un negativo" (primer-par '(-1 -4)) -4)
(probar "primero-que-no-entra: por el ancho"
        (primero-que-no-entra 10 5 '((4 3) (12 2) (9 9)))
        '(12 2))
(probar "primero-que-no-entra: por el alto"
        (primero-que-no-entra 10 5 '((4 3) (9 9) (12 2)))
        '(9 9))
(probar "primero-que-no-entra: justo en el borde entra"
        (primero-que-no-entra 10 5 '((10 5)))
        #f)
(probar "primero-que-no-entra: la vacía" (primero-que-no-entra 10 5 '()) #f)
