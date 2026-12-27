; fuentes: L99-P47, HtDP2e-ej-348, ML-5.23
; Expresiones lógicas: las fórmulas con y, o, no y las variables a y b.
; Para cada una de las cuatro combinaciones de valores, se sustituyen las
; variables por #t o #f y se calcula el valor de la fórmula que queda.

; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; sustituida, de la sección 4.5.
; firma: s-expresion s-expresion (lista-de s-expresion) -> (lista-de s-expresion)
(define (sustituida nuevo viejo l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (cond ((equal? (car l) viejo)
                (cons nuevo (sustituida nuevo viejo (cdr l))))
               (else (cons (car l) (sustituida nuevo viejo (cdr l))))))
        (else (cons (sustituida nuevo viejo (car l))
                    (sustituida nuevo viejo (cdr l))))))

; La barrera de las fórmulas: (no p), (y p q), (o p q); las hojas son
; las constantes #t y #f, o las variables.
; firma: formula -> simbolo
(define (operador f)
  (car f))

; firma: formula -> formula
(define (primer-operando f)
  (cadr f))

; firma: formula -> formula
(define (segundo-operando f)
  (caddr f))

; firma: formula -> booleano
(define (constante? f)
  (boolean? f))

; valor-logico: el valor de una fórmula sin variables. Como valor, de la
; sección, con un case sobre el conectivo; el conectivo «no» tiene un solo
; operando.
; firma: formula -> booleano
(define (valor-logico f)
  (if (constante? f)
      f
      (case (operador f)
        ((no) (not (valor-logico (primer-operando f))))
        ((y) (and (valor-logico (primer-operando f))
                  (valor-logico (segundo-operando f))))
        ((o) (or (valor-logico (primer-operando f))
                 (valor-logico (segundo-operando f)))))))

(valor-logico '(y #t (no #f)))         ; ⇒ #t
(valor-logico '(o #f (y #t #f)))       ; ⇒ #f

; Con variables, la fórmula no tiene valor: primero hay que darles uno.
(define f '(o (y a (no b)) (y (no a) b)))
(sustituida #t 'a f)                   ; ⇒ (o (y #t (no b)) (y (no #t) b))
(valor-logico (sustituida #f 'b (sustituida #t 'a f))) ; ⇒ #t

; fila-de-verdad: los valores de a y de b, y el de la fórmula con ellos.
; firma: formula booleano booleano -> (lista-de booleano)
(define (fila-de-verdad f valor-a valor-b)
  (list valor-a
        valor-b
        (valor-logico (sustituida valor-b 'b (sustituida valor-a 'a f)))))

; tabla-de-verdad: una fila por cada combinación, en el orden de la
; sección 2.5.
; firma: formula -> (lista-de (lista-de booleano))
(define (tabla-de-verdad f)
  (list (fila-de-verdad f #t #t)
        (fila-de-verdad f #t #f)
        (fila-de-verdad f #f #t)
        (fila-de-verdad f #f #f)))

; f es el o exclusivo: verdadera cuando a y b difieren.
(tabla-de-verdad f)                    ; ⇒ ((#t #t #f) (#t #f #t) (#f #t #t) (#f #f #f))
(tabla-de-verdad '(no (y a b)))        ; ⇒ ((#t #t #f) (#t #f #t) (#f #t #t) (#f #f #t))
; Una fórmula cuyo valor no depende de b: la tercera columna repite la
; primera.
(tabla-de-verdad '(o a (y a b)))       ; ⇒ ((#t #t #t) (#t #f #t) (#f #t #f) (#f #f #f))
; Una tautología: verdadera en las cuatro filas.
(tabla-de-verdad '(o a (no a)))        ; ⇒ ((#t #t #t) (#t #f #t) (#f #t #t) (#f #f #t))
