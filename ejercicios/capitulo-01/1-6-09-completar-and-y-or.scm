; fuentes: CS3-fa05-mt1-P1.7, CS3-fa05-mt1-P1.8, CS3-sp01-f-P1e, CS3-fa04-mt1-P1.6, CS3-sp05-mt1-P2.3, CA-1.15, TLS-5.35-5.42
;;; propuesto
; Reemplazar cada ... por un valor que haga que la expresión del
; comentario valga lo que se indica después de ⇒.
; 1. (or hueco-1 'segundo) ⇒ segundo
(define hueco-1 ...)
; 2. (and hueco-2 'segundo) ⇒ segundo
(define hueco-2 ...)
; 3. (or (and hueco-3 'a) 'b) ⇒ b
(define hueco-3 ...)
; 4. (or (and 'x hueco-4) 'y) ⇒ z
(define hueco-4 ...)
; 5. (if (or (> 1 2) (and hueco-5 (< 1 2))) 'verdadera 'falsa) ⇒ verdadera
(define hueco-5 ...)
; 6. (and (or #f hueco-6) (= hueco-6 7)) ⇒ #t
(define hueco-6 ...)
; 7. (or hueco-7 (car '())) ⇒ 5
(define hueco-7 ...)
; 8. (and hueco-8 (car '())) ⇒ #f
(define hueco-8 ...)
; 9. (and (symbol? hueco-9) (eq? hueco-9 'ceibo)) ⇒ #t
(define hueco-9 ...)
; 10. (and (pair? hueco-10) (eq? (car hueco-10) (cdr hueco-10))) ⇒ #t
(define hueco-10 ...)

; 11. Completar la condición del if para que proporcion no divida nunca
;     por cero, y divida siempre que se pueda.
(define (proporcion a b)
  (if ...
      (/ a b)
      'sin-valor))
;;; solucion
(define hueco-1 #f)
(define hueco-2 #t)
(define hueco-3 #f)
(define hueco-4 'z)
(define hueco-5 #t)
(define hueco-6 7)
(define hueco-7 5)
(define hueco-8 #f)
(define hueco-9 'ceibo)
(define hueco-10 '(tala . tala))

(define (proporcion a b)
  (if (not (= b 0))
      (/ a b)
      'sin-valor))
;;; alternativa con-or
(define hueco-1 #f)
(define hueco-2 #t)
(define hueco-3 #f)
(define hueco-4 'z)
(define hueco-5 #t)
(define hueco-6 7)
(define hueco-7 5)
(define hueco-8 #f)
(define hueco-9 'ceibo)
(define hueco-10 '(tala . tala))

(define (proporcion a b)
  (if (or (< b 0) (> b 0))
      (/ a b)
      'sin-valor))
;;; pruebas
(probar "1: (or hueco-1 'segundo)" (or hueco-1 'segundo) 'segundo)
(probar "2: (and hueco-2 'segundo)" (and hueco-2 'segundo) 'segundo)
(probar "3: (or (and hueco-3 'a) 'b)" (or (and hueco-3 'a) 'b) 'b)
(probar "4: (or (and 'x hueco-4) 'y)" (or (and 'x hueco-4) 'y) 'z)
(probar "5: (if (or (> 1 2) (and hueco-5 (< 1 2))) ...)" (if (or (> 1 2) (and hueco-5 (< 1 2))) 'verdadera 'falsa) 'verdadera)
(probar "6: (and (or #f hueco-6) (= hueco-6 7))" (and (or #f hueco-6) (= hueco-6 7)) #t)
(probar "7: (or hueco-7 (car '()))" (or hueco-7 (car '())) 5)
(probar "8: (and hueco-8 (car '()))" (and hueco-8 (car '())) #f)
(probar "9: (and (symbol? hueco-9) (eq? hueco-9 'ceibo))" (and (symbol? hueco-9) (eq? hueco-9 'ceibo)) #t)
(probar "10: (and (pair? hueco-10) (eq? (car hueco-10) (cdr hueco-10)))" (and (pair? hueco-10) (eq? (car hueco-10) (cdr hueco-10))) #t)
(probar "11: con divisor 0 no divide" (proporcion 6 0) 'sin-valor)
(probar "11: con divisor positivo divide" (proporcion 6 3) 2)
(probar "11: con divisor negativo también divide" (proporcion 6 -4) -3/2)
(probar "11: con dividendo 0 divide" (proporcion 0 5) 0)
