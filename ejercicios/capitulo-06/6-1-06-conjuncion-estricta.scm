; fuentes: ML-3.74
;;; propuesto
; La conjunción como procedimiento, de la sección 2.5.
(define (y p q)
  (if p q #f))

; iguales-con-y?: ¿tienen a y b los mismos elementos, en el mismo orden?
; Usa el procedimiento y, que calcula sus dos argumentos.
(define (iguales-con-y? a b)
  (if (null? a)
      (null? b)
      (y (pair? b)
         (y (equal? (car a) (car b))
            (iguales-con-y? (cdr a) (cdr b))))))

; iguales?: lo mismo, pero se detiene en la primera diferencia y no
; falla con listas de largos distintos. Sin el procedimiento y.
(define (iguales? a b)
  ...)
;;; solucion
(define (iguales? a b)
  (if (null? a)
      (null? b)
      (and (pair? b)
           (equal? (car a) (car b))
           (iguales? (cdr a) (cdr b)))))
;;; alternativa con-if
(define (iguales? a b)
  (if (null? a)
      (null? b)
      (if (pair? b)
          (if (equal? (car a) (car b))
              (iguales? (cdr a) (cdr b))
              #f)
          #f)))
;;; alternativa con-cond
(define (iguales? a b)
  (cond ((null? a) (null? b))
        ((null? b) #f)
        ((equal? (car a) (car b)) (iguales? (cdr a) (cdr b)))
        (else #f)))
;;; pruebas
(probar "dos vacías" (iguales? '() '()) #t)
(probar "iguales" (iguales? '(1 (2 3) c) '(1 (2 3) c)) #t)
(probar "difieren al final" (iguales? '(1 2 3) '(1 2 4)) #f)
(probar "la primera más corta" (iguales? '(1 2) '(1 2 3)) #f)
(probar "la segunda más corta" (iguales? '(1 2 3) '(1 2)) #f)
(probar "la segunda vacía" (iguales? '(a) '()) #f)
(probar "se detiene en la primera diferencia" (iguales? '(1 a b) '(2)) #f)
;;; contexto
(define (y p q)
  (if p q #f))
(define (iguales-con-y? a b)
  (if (null? a)
      (null? b)
      (y (pair? b)
         (y (equal? (car a) (car b))
            (iguales-con-y? (cdr a) (cdr b))))))
;;; predecir
(iguales-con-y? '(1 2 3) '(1 2 3))        ; ⇒ #t
; Con listas iguales, la versión con y responde bien: todo lo que calcula de más tiene valor.
(iguales-con-y? '(1 2 3) '(1 2 4))        ; ⇒ #f
; También responde bien cuando difieren, aunque recorre las listas hasta el final.
(iguales-con-y? '(1 2 3) '(1 2))          ; ⇒ error
; Cuando b se acaba, (pair? b) da #f, pero y es un procedimiento: antes de entrar calcula también (car b), y el car de la lista vacía es un error.
(iguales-con-y? '(1 a) '(2))              ; ⇒ error
; Los primeros elementos ya difieren, y la respuesta es #f. Pero y calcula igual la llamada recursiva con los restos, (a) y (), y ahí falla. La versión con and se detiene en el 1 y el 2.
