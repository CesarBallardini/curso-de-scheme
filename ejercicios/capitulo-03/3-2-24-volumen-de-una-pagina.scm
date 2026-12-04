; fuentes: CS2500-S23-HW9-6
;;; propuesto
; Una enciclopedia numera sus páginas de corrido, a través de todos sus
; volúmenes. inicios es la lista creciente de las páginas en que empieza
; cada volumen; el primero es el volumen 1.
; volumen-de: el número del volumen en que está la página p.
; Precondición: p es mayor o igual que el primer inicio.
; (volumen-de 400 '(1 320 615 900)) ; ⇒ 2
; (volumen-de 615 '(1 320 615 900)) ; ⇒ 3

; firma: numero (lista-de numero) -> numero
(define (volumen-de p inicios)
  ...)
;;; solucion
; firma: numero (lista-de numero) -> numero
(define (volumen-de p inicios)
  (cond ((null? (cdr inicios)) 1)
        ((< p (car (cdr inicios))) 1)
        (else (+ 1 (volumen-de p (cdr inicios))))))
;;; pruebas
(define tomos '(1 320 615 900))
(probar "en el segundo" (volumen-de 400 tomos) 2)
(probar "la primera de un volumen" (volumen-de 615 tomos) 3)
(probar "la última de un volumen" (volumen-de 614 tomos) 2)
(probar "la primera de todas" (volumen-de 1 tomos) 1)
(probar "en el último" (volumen-de 1200 tomos) 4)
(probar "un solo volumen" (volumen-de 50 '(1)) 1)
