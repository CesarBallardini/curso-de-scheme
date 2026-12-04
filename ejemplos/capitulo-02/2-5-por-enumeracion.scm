; fuentes: L99-P46, ML-1-ej4, L3-ej6, RFSE-ej-conectivos, DP-ej-suma-por-componentes, DP-5.2-1, MIC-ej-definiciones-por-casos
; Por enumeración: una cláusula por cada fila de la tabla de la función.

; firma: booleano -> booleano
(define (no p)
  (cond ((eq? p #t) #f)
        ((eq? p #f) #t)))

(no #t)                                        ; ⇒ #f
(no #f)                                        ; ⇒ #t
; Fuera de la tabla no hay cláusula: (no 7) no devuelve ningún valor.
(no 7)

; Con dos argumentos, cada fila es una lista de dos booleanos.
; firma: booleano booleano -> booleano
(define (o p q)
  (let ((fila (list p q)))
    (cond ((equal? fila '(#t #t)) #t)
          ((equal? fila '(#t #f)) #t)
          ((equal? fila '(#f #t)) #t)
          ((equal? fila '(#f #f)) #f))))

(o #f #t)                                      ; ⇒ #t
(o #f #f)                                      ; ⇒ #f

; Por composición: las demás se arman con no y o.
(define (implica p q)
  (o (no p) q))

(define (y p q)
  (no (o (no p) (no q))))

(define (no-y p q)
  (no (y p q)))

(define (no-o p q)
  (no (o p q)))

(define (o-exclusivo p q)
  (y (o p q) (no-y p q)))

(define (equivale p q)
  (y (implica p q) (implica q p)))

(implica #t #f)                                ; ⇒ #f
(implica #f #f)                                ; ⇒ #t
(y #t #t)                                      ; ⇒ #t
(o-exclusivo #t #t)                            ; ⇒ #f
(equivale #f #f)                               ; ⇒ #t

; La tabla de verdad de dos variables, como lista: una fila por cada
; combinación, con el valor de la función al final.
(define combinaciones '((#t #t) (#t #f) (#f #t) (#f #f)))

(define (tabla-de-verdad f)
  (map (lambda (fila)
         (list (car fila) (cadr fila) (f (car fila) (cadr fila))))
       combinaciones))

(tabla-de-verdad o-exclusivo)
; ⇒ ((#t #t #f) (#t #f #t) (#f #t #t) (#f #f #f))
(tabla-de-verdad implica)
; ⇒ ((#t #t #t) (#t #f #f) (#f #t #t) (#f #f #t))
(tabla-de-verdad no-y)
; ⇒ ((#t #t #f) (#t #f #t) (#f #t #t) (#f #f #t))

; La implicación sobre números: si x es mayor que 5, es mayor que 3.
(map (lambda (x) (implica (> x 5) (> x 3)))
     '(1 4 6 9))                               ; ⇒ (#t #t #t #t)
