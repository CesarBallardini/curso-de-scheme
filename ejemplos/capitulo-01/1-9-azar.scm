; fuentes: —
; aleatorio: azar puro. Devuelve el par (k . siguiente-semilla).
(aleatorio 1 10)                           ; ⇒ (4 . 33614)
(aleatorio 1 10)                           ; ⇒ (4 . 33614)

; Se pasa la semilla siguiente a la llamada siguiente.
(define primero (aleatorio 1 6))
(define segundo (aleatorio (cdr primero) 6))
(list (car primero) (car segundo))         ; ⇒ (2 3)

; Un dado: 1 más un número de [0, 6). Con cualquier semilla, la tirada está entre 1 y 6.
(define (tirada semilla) (+ 1 (car (aleatorio semilla 6))))
(< 0 (tirada 7) 7)                         ; ⇒ #t
(< 0 (tirada 8) 7)                         ; ⇒ #t
