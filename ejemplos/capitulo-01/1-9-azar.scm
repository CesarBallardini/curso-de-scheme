; aleatorio: azar puro. Devuelve el par (k . siguiente-semilla).
(aleatorio 1 10)                           ; ⇒ (4 . 33614)
(aleatorio 1 10)                           ; ⇒ (4 . 33614)

; Se pasa la semilla siguiente a la llamada siguiente.
(define primero (aleatorio 1 6))
(define segundo (aleatorio (cdr primero) 6))
(list (car primero) (car segundo))         ; ⇒ (2 3)

; Las dos llamadas dieron lo mismo: la semilla es la misma. El resultado está siempre en [0, n).
(define (tirada semilla) (+ 1 (car (aleatorio semilla 6))))
(< 0 (tirada 7) 7)                         ; ⇒ #t
(< 0 (tirada 8) 7)                         ; ⇒ #t
