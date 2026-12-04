; fuentes: CS2500-S23-HW6-7
;;; propuesto
; Una fecha es una lista (anio mes dia). Una entrega es una lista
; (materia fecha ejercicios), con la lista de sus ejercicios (símbolos).
; antes?: si la fecha f1 es anterior a f2.
; ejercicios-antes-de: todos los ejercicios de las entregas que vencen
; antes de la fecha dada, en el orden de la lista.
; (antes? '(2026 4 30) '(2026 5 2)) ; ⇒ #t

; firma: fecha fecha -> booleano
(define (antes? f1 f2)
  ...)

; firma: fecha (lista-de entrega) -> (lista-de simbolo)
(define (ejercicios-antes-de fecha entregas)
  ...)
;;; solucion
; Se compara el año; si empatan, el mes; si también empatan, el día.
; firma: fecha fecha -> booleano
(define (antes? f1 f2)
  (cond ((< (car f1) (car f2)) #t)
        ((> (car f1) (car f2)) #f)
        ((< (car (cdr f1)) (car (cdr f2))) #t)
        ((> (car (cdr f1)) (car (cdr f2))) #f)
        (else (< (car (cdr (cdr f1))) (car (cdr (cdr f2)))))))

; firma: entrega -> fecha
(define (fecha-de e) (car (cdr e)))

; firma: entrega -> (lista-de simbolo)
(define (ejercicios-de e) (car (cdr (cdr e))))

; Filtrar y juntar: los ejercicios de una entrega que vence antes van
; delante de los del resto.
; firma: fecha (lista-de entrega) -> (lista-de simbolo)
(define (ejercicios-antes-de fecha entregas)
  (cond ((null? entregas) '())
        ((antes? (fecha-de (car entregas)) fecha)
         (append (ejercicios-de (car entregas))
                 (ejercicios-antes-de fecha (cdr entregas))))
        (else (ejercicios-antes-de fecha (cdr entregas)))))
;;; pruebas
(define entregas
  '((paradigmas (2026 5 2) (e1 e2))
    (algebra (2026 4 28) (a1))
    (fisica (2026 6 1) (f1 f2 f3))
    (sintaxis (2025 12 15) (s1))))
(probar "antes" (antes? '(2026 4 30) '(2026 5 2)) #t)
(probar "otro año" (antes? '(2025 12 31) '(2026 1 1)) #t)
(probar "mismo día" (antes? '(2026 5 2) '(2026 5 2)) #f)
(probar "después" (antes? '(2026 5 3) '(2026 5 2)) #f)
(probar "ejercicios" (ejercicios-antes-de '(2026 5 10) entregas) '(e1 e2 a1 s1))
(probar "ninguno" (ejercicios-antes-de '(2025 1 1) entregas) '())
(probar "el mismo día no cuenta" (ejercicios-antes-de '(2026 4 28) entregas) '(s1))
