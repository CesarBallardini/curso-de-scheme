; fuentes: ML-1-ej7, DP-Q3.3-3
; Los conectivos, definidos con if. Sobre booleanos dan los mismos valores
; que los de la sección 2.5.
; firma: booleano -> booleano
(define (no p)
  (if p #f #t))

; firma: booleano booleano -> booleano
(define (y p q)
  (if p q #f))

; firma: booleano booleano -> booleano
(define (o p q)
  (if p #t q))

; La definición explícita de la implicación: el nombre solo a la izquierda.
; firma: booleano booleano -> booleano
(define (implica p q)
  (o (no p) q))

; Las ecuaciones de los conectivos, que salen de la regla del if.
(list (no #t) (no #f))                         ; ⇒ (#f #t)
(list (y #t 'q) (y #f 'q))                     ; ⇒ (q #f)
(list (o #t 'q) (o #f 'q))                     ; ⇒ (#t q)

; La definición implícita: dos ecuaciones que implica tiene que cumplir.
;   primera: (y p (implica p q)) = (y p q)
;   segunda: (y (no p) (implica p q)) = (no p)
(define (cumple-la-primera? p q)
  (equal? (y p (implica p q)) (y p q)))

(define (cumple-la-segunda? p q)
  (equal? (y (no p) (implica p q)) (no p)))

; Las cuatro filas de una tabla de verdad de dos variables.
(define filas '((#t #t) (#t #f) (#f #t) (#f #f)))

(map (lambda (fila) (cumple-la-primera? (car fila) (cadr fila)))
     filas)                                    ; ⇒ (#t #t #t #t)
(map (lambda (fila) (cumple-la-segunda? (car fila) (cadr fila)))
     filas)                                    ; ⇒ (#t #t #t #t)

; La prueba de la primera ecuación con p verdadero, paso a paso, con q
; falso: todas las expresiones valen lo mismo.
(y #t (implica #t #f))                         ; ⇒ #f
(implica #t #f)                                ; ⇒ #f
(o (no #t) #f)                                 ; ⇒ #f
(o #f #f)                                      ; ⇒ #f
(y #t #f)                                      ; ⇒ #f

; Un candidato que no cumple: o en lugar de implica. Falla la primera
; ecuación en la fila (#t #f).
(define (candidato p q)
  (o p q))

(map (lambda (fila)
       (equal? (y (car fila) (candidato (car fila) (cadr fila)))
               (y (car fila) (cadr fila))))
     filas)                                    ; ⇒ (#t #f #t #t)
