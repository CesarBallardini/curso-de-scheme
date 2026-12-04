; fuentes: ML-1.11
; El ejemplo 2-7-implicacion-implicita demostró la primera ecuación de la
; implicación. Falta la segunda: (y (no p) (implica p q)) = (no p), para
; todo p y todo q booleanos. Con los conectivos definidos con if:
;;; contexto
(define (no p) (if p #f #t))
(define (y p q) (if p q #f))
(define (o p q) (if p #t q))
(define (implica p q) (o (no p) q))
;;; clasificar
; El caso en que p es #t. Elegir lo que justifica cada paso, o «no vale».
; opciones: el caso supuesto, ecuación de no, ecuación de y, ecuación de o, definición de implica, no vale
"(y (no p) (implica p q)) = (y (no #t) (implica #t q))" ; ⇒ el caso supuesto
; Se reemplaza p por #t en todos los lugares donde aparece.
"(y (no #t) (implica #t q)) = (y #f (implica #t q))" ; ⇒ ecuación de no
; (no #t) = #f.
"(y #f (implica #t q)) = #f"                   ; ⇒ ecuación de y
; (y #f q) = #f para cualquier q: la implicación no hace falta desarrollarla.
"(no p) = (no #t) = #f"                        ; ⇒ ecuación de no
; El lado derecho, en el mismo caso. Los dos lados valen #f.
;;; clasificar
; El caso en que p es #f.
; opciones: el caso supuesto, ecuación de no, ecuación de y, ecuación de o, definición de implica, no vale
"(y (no #f) (implica #f q)) = (y #t (implica #f q))" ; ⇒ ecuación de no
; (no #f) = #t.
"(y #t (implica #f q)) = (implica #f q)"       ; ⇒ ecuación de y
; (y #t q) = q: la conjunción con #t vale lo que valga el otro.
"(implica #f q) = (o (no #f) q)"               ; ⇒ definición de implica
; El cuerpo de implica, con #f en el lugar de p.
"(o (no #f) q) = (o #t q)"                     ; ⇒ ecuación de no
; Otra vez (no #f) = #t, ahora dentro de la disyunción.
"(o #t q) = #t"                                ; ⇒ ecuación de o
; (o #t q) = #t para cualquier q. El lado derecho, (no #f), también vale #t.
"(o #t q) = q"                                 ; ⇒ no vale
; Esa es la ecuación de (o #f q). Con #t, la disyunción vale #t sin mirar q.
;;; escribir
; ? El lado izquierdo de la segunda ecuación con p = #f y q = #f, sin
;   simplificar.
(y (no #f) (implica #f #f))
; Verificar compara el valor, #t, que es el de (no #f): la ecuación se cumple en esa fila.
;;; predecir
; La ecuación comprobada en las cuatro filas de la tabla de verdad.
(map (lambda (fila)
       (equal? (y (no (car fila)) (implica (car fila) (cadr fila)))
               (no (car fila))))
     '((#t #t) (#t #f) (#f #t) (#f #f)))       ; ⇒ (#t #t #t #t)
; Con booleanos, cuatro filas son todos los casos: esta comprobación es otra demostración, por enumeración.
(y (no #t) (implica #t #f))                    ; ⇒ #f
; El caso p = #t de la primera tabla, con q = #f.
