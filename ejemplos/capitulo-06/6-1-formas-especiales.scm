; fuentes: ML-12-ej1, TFP-ej-estricta, TFP-ej-conjuncion-bottom, BB-4.22, TAPL-5.1-estrategias, TAPL-5.3-semantica, CBN-4-equivalencia
; Estrictas e indulgentes. Aquí un error hace el papel del argumento que
; no tiene valor: (/ 1 0) y (car '()) no tienen valor, como un cálculo
; que no termina, pero se cortan enseguida.

; Un procedimiento necesita todos sus argumentos, aunque no los use.
((lambda (x) 7) (/ 1 0))                    ; ⇒ error
(* 0 (/ 1 0))                               ; ⇒ error

; La conjunción de la sección 2.5, como procedimiento.
(define (y p q)
  (if p q #f))
(y #t #t)                                   ; ⇒ #t
(y #f #t)                                   ; ⇒ #f
(y #f (/ 1 0))                              ; ⇒ error

; and es una forma especial: con #f adelante, no mira lo demás.
(and #f (/ 1 0))                            ; ⇒ #f
(and (/ 1 0) #f)                            ; ⇒ error
(or #t (/ 1 0))                             ; ⇒ #t
(or (/ 1 0) #t)                             ; ⇒ error

; if necesita la condición, y solo la rama que elige.
(if (> 2 1) 'mayor (/ 1 0))                 ; ⇒ mayor
(if (< 2 1) (/ 1 0) 'menor)                 ; ⇒ menor
(if (/ 1 0) 'mayor 'menor)                  ; ⇒ error
(cond ((> 2 1) 'primera)
      (else (car '())))                     ; ⇒ primera

; Para qué sirve: la primera pregunta protege a la segunda.
(define (empieza-con? x l)
  (and (pair? l)
       (eq? (car l) x)))
(empieza-con? 'a '(a b))                    ; ⇒ #t
(empieza-con? 'a '(b a))                    ; ⇒ #f
(empieza-con? 'a '())                       ; ⇒ #f

; Con el procedimiento y, el car se calcula aunque la lista sea vacía.
(define (empieza-con-y? x l)
  (y (pair? l)
     (eq? (car l) x)))
(empieza-con-y? 'a '(a b))                  ; ⇒ #t
(empieza-con-y? 'a '())                     ; ⇒ error
