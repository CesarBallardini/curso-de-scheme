; fuentes: —
; La función de Ackermann como un flujo de filas. La fila m es el flujo
; A(m,0), A(m,1), A(m,2), …, y las filas forman otro flujo.
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (naturales-desde n)
  (cons n (delay (naturales-desde (+ n 1)))))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; La fila 0: A(0,n) = n + 1.
(define fila-0
  (naturales-desde 1))

; fila-siguiente: la fila m + 1 a partir de la fila m. Empieza en
; A(m+1,0) = A(m,1), y cada elemento siguiente es la fila m en la
; posición del anterior: A(m+1,n) = A(m, A(m+1,n-1)).
; firma: (flujo-de natural) -> (flujo-de natural)
(define (fila-siguiente fila)
  (let desde ((anterior (elemento fila 1)))
    (cons anterior (delay (desde (elemento fila anterior))))))

; Las filas: la fila 0, y después la siguiente de cada fila.
; firma: (flujo-de (flujo-de natural))
(define filas
  (cons fila-0 (delay (mapa-flujo fila-siguiente filas))))

(primeros 6 (elemento filas 0))                 ; ⇒ (1 2 3 4 5 6)
(primeros 6 (elemento filas 1))                 ; ⇒ (2 3 4 5 6 7)
(primeros 6 (elemento filas 2))                 ; ⇒ (3 5 7 9 11 13)
(primeros 4 (elemento filas 3))                 ; ⇒ (5 13 29 61)

; A(m,n) es el elemento n de la fila m.
(define (ackermann-de-filas m n)
  (elemento (elemento filas m) n))

(ackermann-de-filas 2 3)                        ; ⇒ 9
(ackermann-de-filas 3 3)                        ; ⇒ 61

; La misma función con la recursión de las ecuaciones (ejercicio 6-1-08).
(define (ackermann m n)
  (cond ((= m 0) (+ n 1))
        ((= n 0) (ackermann (- m 1) 1))
        (else (ackermann (- m 1) (ackermann m (- n 1))))))

(ackermann 3 3)                                 ; ⇒ 61
(equal? (primeros 5 (elemento filas 3))
        (map (lambda (n) (ackermann 3 n)) '(0 1 2 3 4)))
                                                ; ⇒ #t
