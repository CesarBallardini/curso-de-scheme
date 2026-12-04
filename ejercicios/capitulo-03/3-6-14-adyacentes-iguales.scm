; fuentes: CS3-sp05-mt1-P3
;;; propuesto
; adyacentes-iguales: cuántas veces un elemento es igual al siguiente.
; (adyacentes-iguales '(a a a b)) ; ⇒ 2
; (adyacentes-iguales '(no me no me)) ; ⇒ 0

; firma: (lista-de a) -> natural
(define (adyacentes-iguales l)
  ...)
;;; solucion
; El molde «contar» con una pregunta que mira dos elementos: hacen falta
; dos para tener un par de vecinos.
; firma: (lista-de a) -> natural
(define (adyacentes-iguales l)
  (cond ((or (null? l) (null? (cdr l))) 0)
        ((equal? (car l) (car (cdr l))) (+ 1 (adyacentes-iguales (cdr l))))
        (else (adyacentes-iguales (cdr l)))))
;;; pruebas
(probar "tres a" (adyacentes-iguales '(a a a b)) 2)
(probar "ninguno" (adyacentes-iguales '(no me no me)) 0)
(probar "dos tramos" (adyacentes-iguales '(1 1 2 3 3)) 2)
(probar "la vacía" (adyacentes-iguales '()) 0)
(probar "uno solo" (adyacentes-iguales '(x)) 0)
(probar "cuatro iguales" (adyacentes-iguales '(z z z z)) 3)
