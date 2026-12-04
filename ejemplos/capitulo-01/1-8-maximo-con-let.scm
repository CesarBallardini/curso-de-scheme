; fuentes: FRSF-rkt01-molde5, COMP210-S03-Lab07
; El máximo del resto se calcula una vez y se nombra con let.
(define (maximo-de-lista l)
  (if (null? (cdr l))
      (car l)
      (let ((maximo-del-resto (maximo-de-lista (cdr l))))
        (if (> (car l) maximo-del-resto)
            (car l)
            maximo-del-resto))))
(maximo-de-lista '(7))                        ; ⇒ 7
(maximo-de-lista '(3 9 4))                    ; ⇒ 9
(maximo-de-lista '(8 2 5))                    ; ⇒ 8
(maximo-de-lista '(-4 -9 -1 -7))              ; ⇒ -1

; Sin let, el máximo del resto se calcula una vez para comparar y otra
; para devolverlo. Esta versión devuelve el par (máximo . llamadas),
; para contar cuántas veces se la llama.
(define (maximo-doble-contado l)
  (if (null? (cdr l))
      (cons (car l) 1)
      (let ((primera (maximo-doble-contado (cdr l))))
        (if (> (car l) (car primera))
            (cons (car l) (+ 1 (cdr primera)))
            (let ((segunda (maximo-doble-contado (cdr l))))
              (cons (car segunda) (+ 1 (cdr primera) (cdr segunda))))))))
(maximo-doble-contado '(5 4 3 2 1))           ; ⇒ (5 . 5)
(maximo-doble-contado '(1 2 3 4 5))           ; ⇒ (5 . 31)
(cdr (maximo-doble-contado '(1 2 3 4 5 6 7 8 9 10))) ; ⇒ 1023
