; fuentes: —
; El estado que entra y sale. (aleatorio semilla n), de la biblioteca del
; curso, devuelve un par: en el car, un número entre 0 y n - 1; en el cdr,
; la semilla para la llamada siguiente.
(aleatorio 42 6)                               ; ⇒ (1 . 722701)
(aleatorio 42 6)                               ; ⇒ (1 . 722701)
(aleatorio 722701 6)                           ; ⇒ (3 . 1409034279)

; Una tirada de dado: un número de 1 a 6, y la semilla que sigue.
(define (tirada semilla)
  (let ((par (aleatorio semilla 6)))
    (cons (+ 1 (car par)) (cdr par))))

(tirada 42)                                    ; ⇒ (2 . 722701)

; Dos tiradas encadenadas: la segunda recibe la semilla de la primera.
(let* ((primera (tirada 42))
       (segunda (tirada (cdr primera))))
  (list (car primera) (car segunda)))          ; ⇒ (2 4)

; Con la misma semilla, la misma tirada: el dado no cambia solo.
(let* ((primera (tirada 42))
       (segunda (tirada 42)))
  (list (car primera) (car segunda)))          ; ⇒ (2 2)

; Una función que usa el estado también lo devuelve: la suma de dos
; dados y la semilla que queda.
(define (dos-dados semilla)
  (let* ((primera (tirada semilla))
         (segunda (tirada (cdr primera))))
    (cons (+ (car primera) (car segunda)) (cdr segunda))))

(dos-dados 42)                                 ; ⇒ (6 . 1409034279)

; Dos rondas: la segunda empieza donde terminó la primera.
(let* ((ronda-1 (dos-dados 42))
       (ronda-2 (dos-dados (cdr ronda-1))))
  (list (car ronda-1) (car ronda-2)))          ; ⇒ (6 8)
