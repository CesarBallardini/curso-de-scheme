; fuentes: ML-1.4, HtDP2e-ej-15, CS2500-S23-HW2-4, DP-ej-cifra-a-caracter, DP-Q5.2-1
;;; propuesto
; y: la conjunción, con una cláusula por cada fila de su tabla.
; implica: la implicación, también por enumeración, sin and, or ni not.
; (y #t #f) ; ⇒ #f
; (implica #f #t) ; ⇒ #t

; firma: booleano booleano -> booleano
(define (y p q)
  ...)

; firma: booleano booleano -> booleano
(define (implica p q)
  ...)
;;; solucion
; firma: booleano booleano -> booleano
(define (y p q)
  (let ((fila (list p q)))
    (cond ((equal? fila '(#t #t)) #t)
          ((equal? fila '(#t #f)) #f)
          ((equal? fila '(#f #t)) #f)
          ((equal? fila '(#f #f)) #f))))

; firma: booleano booleano -> booleano
(define (implica p q)
  (let ((fila (list p q)))
    (cond ((equal? fila '(#t #t)) #t)
          ((equal? fila '(#t #f)) #f)
          ((equal? fila '(#f #t)) #t)
          ((equal? fila '(#f #f)) #t))))
;;; alternativa por-casos
; firma: booleano booleano -> booleano
(define (y p q)
  (if p q #f))

; firma: booleano booleano -> booleano
(define (implica p q)
  (if p q #t))
;;; alternativa por-composicion
; firma: booleano booleano -> booleano
(define (y p q)
  (not (or (not p) (not q))))

; firma: booleano booleano -> booleano
(define (implica p q)
  (or (not p) q))
;;; pruebas
(probar "(y #t #t)" (y #t #t) #t)
(probar "(y #t #f)" (y #t #f) #f)
(probar "(y #f #t)" (y #f #t) #f)
(probar "(y #f #f)" (y #f #f) #f)
(probar "(implica #t #t)" (implica #t #t) #t)
(probar "(implica #t #f)" (implica #t #f) #f)
(probar "(implica #f #t)" (implica #f #t) #t)
(probar "(implica #f #f)" (implica #f #f) #t)
(probar "la implicación no es simétrica" (list (implica #t #f) (implica #f #t)) '(#f #t))
